Imports System.Configuration
Imports System.Data
Imports System.Globalization
Imports System.Text.RegularExpressions
Imports MySql.Data.MySqlClient

Public Class Inventario
    Inherits System.Web.UI.Page

    ReadOnly connString As String = ConfigurationManager.ConnectionStrings("InventarioDB").ConnectionString
    Private Const PageSize As Integer = 10
    Private Property CurrentPage As Integer
        Get
            If ViewState("CurrentPage") IsNot Nothing Then
                Return Convert.ToInt32(ViewState("CurrentPage"))
            End If
            Return 1
        End Get
        Set(ByVal value As Integer)
            ViewState("CurrentPage") = value
        End Set
    End Property

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs) Handles Me.Load
        Response.ContentEncoding = System.Text.Encoding.UTF8
        Response.HeaderEncoding = System.Text.Encoding.UTF8
        CargarEquipos()
        If Not IsPostBack Then
            CurrentPage = 1
            ActualizarDashboard()
        End If
    End Sub

    Private Function ObtenerEquipoFiltrado() As DataTable
        Dim dt As New DataTable()
        Using conn As New MySqlConnection(connString)
            Dim sql As String = "SELECT id, codigo_activo, nombre_equipo, categoria, cantidad, precio_estimado, estado, fecha_ingreso FROM equipos WHERE 1=1"
            Dim cmd As New MySqlCommand(sql, conn)

            Dim busqueda As String = txtBusqueda.Text.Trim()
            If Not String.IsNullOrEmpty(busqueda) Then
                sql &= " AND (nombre_equipo LIKE @busqueda OR categoria LIKE @busqueda OR codigo_activo LIKE @busqueda)"
                cmd.Parameters.AddWithValue("@busqueda", "%" & busqueda & "%")
            End If

            Dim filtroCategoria As String = ddlFiltroCategoria.Value
            If Not String.IsNullOrEmpty(filtroCategoria) Then
                sql &= " AND categoria = @categoria"
                cmd.Parameters.AddWithValue("@categoria", filtroCategoria)
            End If

            Dim filtroEstado As String = ddlFiltroEstado.Value
            If Not String.IsNullOrEmpty(filtroEstado) Then
                sql &= " AND estado = @estado"
                cmd.Parameters.AddWithValue("@estado", filtroEstado)
            End If

            sql &= " ORDER BY id DESC"
            cmd.CommandText = sql
            Dim da As New MySqlDataAdapter(cmd)
            da.Fill(dt)
        End Using
        Return dt
    End Function

    Private Sub CargarEquipos()
        Dim dt As DataTable = ObtenerEquipoFiltrado()
        Dim totalRegistros As Integer = dt.Rows.Count
        Dim totalPaginas As Integer = CInt(Math.Ceiling(totalRegistros / PageSize))

        If CurrentPage > totalPaginas AndAlso totalPaginas > 0 Then
            CurrentPage = totalPaginas
        End If

        Dim startIndex As Integer = (CurrentPage - 1) * PageSize
        Dim dtPagina As DataTable = dt.Clone()

        For i As Integer = startIndex To Math.Min(startIndex + PageSize - 1, totalRegistros - 1)
            dtPagina.ImportRow(dt.Rows(i))
        Next

        gvEquipos.DataSource = dtPagina
        gvEquipos.DataBind()

        Dim desde As Integer = If(totalRegistros > 0, startIndex + 1, 0)
        Dim hasta As Integer = Math.Min(startIndex + PageSize, totalRegistros)
        lblPaginacion.Text = "Mostrando " & desde & "-" & hasta & " de " & totalRegistros.ToString("N0")

        GenerarPaginacion(totalPaginas)
    End Sub

    Private Sub GenerarPaginacion(ByVal totalPaginas As Integer)
        Dim items As New List(Of Object)()

        For i As Integer = 1 To totalPaginas
            Dim cssClase As String = "pagination-btn"
            If i = CurrentPage Then
                cssClase &= " active"
            End If
            items.Add(New With {
                .Texto = i.ToString(),
                .Numero = i.ToString(),
                .CssClase = cssClase
            })
        Next

        rptPaginacion.DataSource = items
        rptPaginacion.DataBind()

        btnPaginaAnterior.Enabled = CurrentPage > 1
        btnPaginaSiguiente.Enabled = CurrentPage < totalPaginas
    End Sub

    Protected Sub btnPagina_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim btn As Button = CType(sender, Button)
        CurrentPage = Convert.ToInt32(btn.CommandArgument)
        CargarEquipos()
    End Sub

    Protected Sub btnPaginaAnterior_Click(ByVal sender As Object, ByVal e As EventArgs)
        If CurrentPage > 1 Then
            CurrentPage -= 1
            CargarEquipos()
        End If
    End Sub

    Protected Sub btnPaginaSiguiente_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim dt As DataTable = ObtenerEquipoFiltrado()
        Dim totalPaginas As Integer = CInt(Math.Ceiling(dt.Rows.Count / PageSize))
        If CurrentPage < totalPaginas Then
            CurrentPage += 1
            CargarEquipos()
        End If
    End Sub

    Private Sub ActualizarDashboard()
        Using conn As New MySqlConnection(connString)
            AbrirConexion(conn)

            Dim sqlTotal As String = "SELECT COUNT(*) FROM equipos"
            Dim cmdTotal As New MySqlCommand(sqlTotal, conn)
            Dim totalEquipos As Integer = Convert.ToInt32(cmdTotal.ExecuteScalar())
            lblTotalEquipos.Text = totalEquipos.ToString("N0")

            Dim sqlReparacion As String = "SELECT COUNT(*) FROM equipos WHERE estado = @estado"
            Dim cmdReparacion As New MySqlCommand(sqlReparacion, conn)
            cmdReparacion.Parameters.AddWithValue("@estado", "En Reparacion")
            Dim totalReparacion As Integer = Convert.ToInt32(cmdReparacion.ExecuteScalar())
            lblEnReparacion.Text = totalReparacion.ToString()

            Dim sqlValor As String = "SELECT COALESCE(SUM(cantidad * precio_estimado), 0) FROM equipos"
            Dim cmdValor As New MySqlCommand(sqlValor, conn)
            Dim valorTotal As Decimal = Convert.ToDecimal(cmdValor.ExecuteScalar())
            lblValorTotal.Text = "$" & valorTotal.ToString("N2")
        End Using
    End Sub

    Protected Sub btnGuardar_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnGuardar.Click
        If Not ValidarDatos() Then Return

        Dim cantidad As Integer = Integer.Parse(txtCantidad.Text.Trim(), NumberStyles.Integer, CultureInfo.InvariantCulture)
        Dim precio As Decimal = Decimal.Parse(txtPrecio.Text.Trim(), NumberStyles.Number, CultureInfo.InvariantCulture)
        Dim estado As String = ddlEstado.SelectedValue

        If cantidad = 0 AndAlso estado <> "Dado de Baja" Then
            estado = "Dado de Baja"
            ddlEstado.SelectedValue = "Dado de Baja"
            MostrarMensaje("Advertencia: La cantidad es 0. Estado cambiado automaticamente a 'Dado de Baja'.", "warning")
        End If

        Using conn As New MySqlConnection(connString)
            AbrirConexion(conn)

            If String.IsNullOrEmpty(hfIdEdit.Value) Then
                Dim sqlCheck As String = "SELECT COUNT(*) FROM equipos WHERE codigo_activo = @codigo"
                Dim cmdCheck As New MySqlCommand(sqlCheck, conn)
                cmdCheck.Parameters.AddWithValue("@codigo", txtCodigo.Text.Trim())
                Dim existe As Integer = Convert.ToInt32(cmdCheck.ExecuteScalar())

                If existe > 0 Then
                    MostrarMensaje("Error: Ya existe un equipo con ese codigo activo.", "danger")
                    Return
                End If

                Dim sql As String = "INSERT INTO equipos (codigo_activo, nombre_equipo, categoria, cantidad, precio_estimado, estado, fecha_ingreso) VALUES (@codigo, @nombre, @categoria, @cantidad, @precio, @estado, @fecha)"
                Dim cmd As New MySqlCommand(sql, conn)
                cmd.Parameters.AddWithValue("@codigo", txtCodigo.Text.Trim())
                cmd.Parameters.AddWithValue("@nombre", txtNombre.Text.Trim())
                cmd.Parameters.AddWithValue("@categoria", ddlCategoria.SelectedValue)
                cmd.Parameters.AddWithValue("@cantidad", cantidad)
                cmd.Parameters.AddWithValue("@precio", precio)
                cmd.Parameters.AddWithValue("@estado", estado)
                cmd.Parameters.AddWithValue("@fecha", DateTime.Now.Date)
                cmd.ExecuteNonQuery()
                MostrarMensaje("Equipo registrado exitosamente.", "success")
            Else
                Dim sql As String = "UPDATE equipos SET codigo_activo=@codigo, nombre_equipo=@nombre, categoria=@categoria, cantidad=@cantidad, precio_estimado=@precio, estado=@estado WHERE id=@id"
                Dim cmd As New MySqlCommand(sql, conn)
                cmd.Parameters.AddWithValue("@id", Convert.ToInt32(hfIdEdit.Value))
                cmd.Parameters.AddWithValue("@codigo", txtCodigo.Text.Trim())
                cmd.Parameters.AddWithValue("@nombre", txtNombre.Text.Trim())
                cmd.Parameters.AddWithValue("@categoria", ddlCategoria.SelectedValue)
                cmd.Parameters.AddWithValue("@cantidad", cantidad)
                cmd.Parameters.AddWithValue("@precio", precio)
                cmd.Parameters.AddWithValue("@estado", estado)
                cmd.ExecuteNonQuery()
                MostrarMensaje("Equipo actualizado exitosamente.", "success")
            End If
        End Using

        LimpiarFormulario()
        CurrentPage = 1
        CargarEquipos()
        ActualizarDashboard()
    End Sub

    Protected Sub btnCancelar_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnCancelar.Click
        LimpiarFormulario()
    End Sub

    Protected Sub btnBuscar_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnBuscar.Click
        CurrentPage = 1
        CargarEquipos()
    End Sub

    Protected Sub btnLimpiar_Click(ByVal sender As Object, ByVal e As EventArgs) Handles btnLimpiar.Click
        txtBusqueda.Text = ""
        ddlFiltroCategoria.Value = ""
        ddlFiltroEstado.Value = ""
        CurrentPage = 1
        CargarEquipos()
    End Sub

    Protected Sub btnEliminarConfirmado_Click(ByVal sender As Object, ByVal e As EventArgs)
        Dim idStr As String = hfIdDelete.Value
        If String.IsNullOrEmpty(idStr) Then Return
        Dim id As Integer = Convert.ToInt32(idStr)

        Using conn As New MySqlConnection(connString)
            Dim sql As String = "DELETE FROM equipos WHERE id=@id"
            Dim cmd As New MySqlCommand(sql, conn)
            cmd.Parameters.AddWithValue("@id", id)
            AbrirConexion(conn)
            cmd.ExecuteNonQuery()
        End Using

        hfIdDelete.Value = ""
        MostrarMensaje("Equipo eliminado exitosamente.", "success")
        CargarEquipos()
        ActualizarDashboard()
    End Sub

    Protected Sub gvEquipos_RowEditing(ByVal sender As Object, ByVal e As GridViewEditEventArgs)
        If e.NewEditIndex >= 0 AndAlso e.NewEditIndex < gvEquipos.DataKeys.Count Then
            Dim id As Integer = Convert.ToInt32(gvEquipos.DataKeys(e.NewEditIndex).Value)

            Using conn As New MySqlConnection(connString)
                Dim sql As String = "SELECT id, codigo_activo, nombre_equipo, categoria, cantidad, precio_estimado, estado FROM equipos WHERE id=@id"
                Dim cmd As New MySqlCommand(sql, conn)
                cmd.Parameters.AddWithValue("@id", id)
                AbrirConexion(conn)
                Dim reader As MySqlDataReader = cmd.ExecuteReader()

                If reader.Read() Then
                    hfIdEdit.Value = reader("id").ToString()
                    txtCodigo.Text = reader("codigo_activo").ToString()
                    txtNombre.Text = reader("nombre_equipo").ToString()
                    ddlCategoria.SelectedValue = reader("categoria").ToString()
                    txtCantidad.Text = reader("cantidad").ToString()
                    txtPrecio.Text = Convert.ToDecimal(reader("precio_estimado")).ToString("F2")
                    ddlEstado.SelectedValue = reader("estado").ToString()
                    lblFormularioTitulo.Text = "Editar Equipo (ID: " & id & ")"
                    btnGuardar.Text = "Actualizar Equipo"
                End If
            End Using
        End If

        e.Cancel = True
    End Sub

    Protected Sub gvEquipos_RowDeleting(ByVal sender As Object, ByVal e As GridViewDeleteEventArgs)
        Dim id As Integer = Convert.ToInt32(gvEquipos.DataKeys(e.RowIndex).Value)

        Using conn As New MySqlConnection(connString)
            Dim sql As String = "DELETE FROM equipos WHERE id=@id"
            Dim cmd As New MySqlCommand(sql, conn)
            cmd.Parameters.AddWithValue("@id", id)
            AbrirConexion(conn)
            cmd.ExecuteNonQuery()
        End Using

        MostrarMensaje("Equipo eliminado exitosamente.", "success")
        CargarEquipos()
        ActualizarDashboard()
    End Sub

    Protected Sub gvEquipos_RowDataBound(ByVal sender As Object, ByVal e As GridViewRowEventArgs)
        If e.Row.RowType = DataControlRowType.DataRow Then
            Dim dataItem As Object = e.Row.DataItem
            If dataItem IsNot Nothing Then
                Dim idEquipo As Object = DataBinder.Eval(dataItem, "id")
                If idEquipo IsNot Nothing Then
                    e.Row.Attributes("data-id") = idEquipo.ToString()
                End If
            End If

            Dim badgeEstado As HtmlGenericControl = TryCast(e.Row.FindControl("badgeEstado"), HtmlGenericControl)
            If badgeEstado IsNot Nothing Then
                Dim estado As String = DataBinder.Eval(e.Row.DataItem, "estado").ToString()
                Select Case estado
                    Case "Disponible"
                        badgeEstado.Attributes("class") = "inline-flex items-center gap-1.5 px-2.5 py-1 rounded-md bg-green-100 text-green-700 text-xs font-semibold"
                        Dim dot As HtmlGenericControl = TryCast(badgeEstado.FindControl(""), HtmlGenericControl)
                    Case "En Reparacion"
                        badgeEstado.Attributes("class") = "inline-flex items-center gap-1.5 px-2.5 py-1 rounded-md bg-red-100 text-red-700 text-xs font-semibold"
                    Case "Dado de Baja"
                        badgeEstado.Attributes("class") = "inline-flex items-center gap-1.5 px-2.5 py-1 rounded-md bg-gray-100 text-gray-700 text-xs font-semibold"
                End Select
            End If

            Dim iconoEquipo As HtmlGenericControl = TryCast(e.Row.FindControl("iconoEquipo"), HtmlGenericControl)
            If iconoEquipo IsNot Nothing Then
                Dim categoria As String = DataBinder.Eval(e.Row.DataItem, "categoria").ToString()
                Select Case categoria
                    Case "Hardware", "Computadoras"
                        iconoEquipo.InnerText = "computer"
                    Case "Software"
                        iconoEquipo.InnerText = "code"
                    Case "Redes"
                        iconoEquipo.InnerText = "lan"
                    Case "Periféricos"
                        iconoEquipo.InnerText = "print"
                    Case "Telecomunicaciones"
                        iconoEquipo.InnerText = "phone"
                    Case "Mobiliario"
                        iconoEquipo.InnerText = "chair"
                    Case Else
                        iconoEquipo.InnerText = "inventory_2"
                End Select
            End If
        End If
    End Sub

    Private Function ValidarDatos() As Boolean
        If String.IsNullOrEmpty(txtCodigo.Text.Trim()) Then
            MostrarMensaje("El código activo es obligatorio.", "danger")
            Return False
        End If

        If String.IsNullOrEmpty(txtNombre.Text.Trim()) Then
            MostrarMensaje("El nombre del equipo es obligatorio.", "danger")
            Return False
        End If

        If String.IsNullOrEmpty(ddlCategoria.SelectedValue) Then
            MostrarMensaje("Seleccione una categoría.", "danger")
            Return False
        End If

        If String.IsNullOrEmpty(ddlEstado.SelectedValue) Then
            MostrarMensaje("Seleccione un estado.", "danger")
            Return False
        End If

        Dim cantidad As Integer
        If String.IsNullOrEmpty(txtCantidad.Text.Trim()) Then
            MostrarMensaje("La cantidad es obligatoria.", "danger")
            Return False
        End If

        If Not Integer.TryParse(txtCantidad.Text.Trim(), NumberStyles.Integer, CultureInfo.InvariantCulture, cantidad) Then
            MostrarMensaje("La cantidad debe ser un número entero válido.", "danger")
            Return False
        End If

        If Not Regex.IsMatch(txtCantidad.Text.Trim(), "^\d{1,11}$") Then
            MostrarMensaje("La cantidad solo puede contener números (máx. 11 dígitos).", "danger")
            Return False
        End If

        If cantidad <= 0 Then
            MostrarMensaje("La cantidad debe ser mayor a 0.", "danger")
            Return False
        End If

        Dim precio As Decimal
        If String.IsNullOrEmpty(txtPrecio.Text.Trim()) Then
            MostrarMensaje("El precio es obligatorio.", "danger")
            Return False
        End If

        If Not Decimal.TryParse(txtPrecio.Text.Trim(), NumberStyles.Number, CultureInfo.InvariantCulture, precio) Then
            MostrarMensaje("El precio debe ser un número válido.", "danger")
            Return False
        End If

        If Not Regex.IsMatch(txtPrecio.Text.Trim(), "^\d{1,8}(\.\d{1,2})?$") Then
            MostrarMensaje("Formato de precio inv\u00e1lido. Use: 1234 o 1234.56", "danger")
            Return False
        End If

        If precio <= 0 Then
            MostrarMensaje("El precio debe ser mayor a cero.", "danger")
            Return False
        End If

        Return True
    End Function

    Private Sub LimpiarFormulario()
        hfIdEdit.Value = ""
        txtCodigo.Text = ""
        txtNombre.Text = ""
        ddlCategoria.SelectedIndex = 0
        ddlEstado.SelectedIndex = 0
        txtCantidad.Text = ""
        txtPrecio.Text = ""
        lblMensaje.Visible = False
        lblFormularioTitulo.Text = "Registrar Nuevo Equipo"
        btnGuardar.Text = "Guardar Equipo"
    End Sub

    Private Sub MostrarMensaje(ByVal mensaje As String, ByVal tipo As String)
        lblMensaje.Text = mensaje
        lblMensaje.Visible = True
        Select Case tipo
            Case "success"
                lblMensaje.CssClass = "block mb-3 px-4 py-3 rounded-xl bg-green-100 text-green-800 text-sm font-medium"
            Case "danger"
                lblMensaje.CssClass = "block mb-3 px-4 py-3 rounded-xl bg-red-100 text-red-800 text-sm font-medium"
            Case "warning"
                lblMensaje.CssClass = "block mb-3 px-4 py-3 rounded-xl bg-yellow-100 text-yellow-800 text-sm font-medium"
            Case Else
                lblMensaje.CssClass = "block mb-3 px-4 py-3 rounded-xl bg-blue-100 text-blue-800 text-sm font-medium"
        End Select
    End Sub

    Private Sub AbrirConexion(conn As MySqlConnection)
        conn.Open()
        Dim setNames As New MySqlCommand("SET NAMES utf8mb4", conn)
        setNames.ExecuteNonQuery()
    End Sub

End Class

