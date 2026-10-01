<%@ Page Title="Inventario" Language="VB" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Inventario.aspx.vb" Inherits="TechStock.Inventario" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        select{background-image:none!important;-webkit-appearance:none!important;-moz-appearance:none!important;appearance:none!important}
        .fade-in{animation:fadeIn .6s ease-out forwards;opacity:0}
        .slide-up-delay-1{animation:slideUpFade .6s cubic-bezier(.16,1,.3,1) .1s forwards;opacity:0}
        .slide-up-delay-2{animation:slideUpFade .6s cubic-bezier(.16,1,.3,1) .2s forwards;opacity:0}
        .slide-up-delay-3{animation:slideUpFade .6s cubic-bezier(.16,1,.3,1) .3s forwards;opacity:0}
        .slide-up-delay-4{animation:slideUpFade .6s cubic-bezier(.16,1,.3,1) .4s forwards;opacity:0}
        .slide-up-delay-5{animation:slideUpFade .6s cubic-bezier(.16,1,.3,1) .5s forwards;opacity:0}
        @keyframes fadeIn{to{opacity:1}}
        @keyframes slideUpFade{0%{opacity:0;transform:translateY(30px)}100%{opacity:1;transform:translateY(0)}}
        @keyframes float{0%,100%{transform:translateY(0)}50%{transform:translateY(-5px)}}
        .icon-float{animation:float 3s ease-in-out infinite}
        .filter-btn{display:inline-flex;align-items:center;gap:8px;padding:8px 16px;border-radius:12px;border:1px solid #c0c8cb;background:transparent;color:#40484b;font-size:14px;font-weight:500;cursor:pointer;transition:all 0.2s;white-space:nowrap;font-family:'Inter',sans-serif}
        .filter-btn:hover{background:#edeeef}
        .filter-btn.active{background:#003441;color:#fff;border-color:#003441}
        .pagination-btn{width:32px;height:32px;border-radius:8px;display:flex;align-items:center;justify-content:center;border:none;cursor:pointer;font-size:14px;font-weight:500;font-family:'Inter',sans-serif;transition:all 0.2s}
        .pagination-btn.active{background:#003441;color:#fff}
        .pagination-btn:not(.active){background:transparent;color:#40484b}
        .pagination-btn:not(.active):hover{background:#edeeef}
        .pagination-btn:disabled{opacity:0.4;cursor:not-allowed}
        .table-row{border-bottom:1px solid rgba(192,200,203,0.1);transition:background 0.2s}
        .table-row:hover{background:rgba(249,249,250,0.5)}
        .filter-dropdown{position:relative;display:inline-block}
        .filter-dropdown-content{display:none;position:fixed;background:#fff;border:1px solid #c0c8cb;border-radius:12px;box-shadow:0 10px 40px -10px rgba(0,0,0,0.1);z-index:9999;min-width:200px;padding:8px}
        .filter-dropdown-content.show{display:block}
        .filter-dropdown-item{padding:8px 12px;border-radius:8px;cursor:pointer;font-size:14px;color:#191c1d;transition:background 0.15s}
        .filter-dropdown-item:hover{background:#edeeef}
        .filter-dropdown-item.selected{background:#003441;color:#fff}
        .input-error{border-color:#dc2626!important;box-shadow:0 0 0 2px rgba(220,38,38,0.15)!important}
        .field-error{color:#dc2626;font-size:12px;margin-top:4px;display:block}
        .field-valid{border-color:#16a34a!important;box-shadow:0 0 0 2px rgba(22,163,74,0.1)!important}
        .modal-overlay{position:fixed;inset:0;background:rgba(0,0,0,0.5);backdrop-filter:blur(4px);display:flex;align-items:center;justify-content:center;z-index:10000;opacity:0;visibility:hidden;transition:all 0.3s ease}
        .modal-overlay.active{opacity:1;visibility:visible}
        .modal-box{background:#fff;border-radius:20px;padding:32px;max-width:420px;width:90%;transform:scale(0.9) translateY(20px);transition:transform 0.3s ease;box-shadow:0 25px 50px -12px rgba(0,0,0,0.25)}
        .modal-overlay.active .modal-box{transform:scale(1) translateY(0)}
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        "on-surface-variant": "#40484b",
                        "surface-bright": "#f9f9fa",
                        "secondary": "#00687b",
                        "primary": "#003441",
                        "error": "#ba1a1a",
                        "outline-variant": "#c0c8cb",
                        "surface-variant": "#e1e2e4",
                        "surface": "#f9f9fa",
                        "surface-container": "#edeeef",
                        "on-primary": "#ffffff",
                        "surface-container-high": "#e7e8e9",
                        "surface-container-lowest": "#ffffff",
                        "primary-container": "#0f4c5c",
                        "surface-container-low": "#f3f4f5",
                        "on-surface": "#191c1d",
                        "outline": "#70787c"
                    },
                    fontFamily: { "body-md": ["Inter"], "number-xl": ["Inter"], "headline-md": ["Inter"], "label-md": ["Inter"] },
                    fontSize: {
                        "body-md": ["16px", { lineHeight: "24px", fontWeight: "400" }],
                        "number-xl": ["40px", { lineHeight: "48px", fontWeight: "700" }],
                        "headline-md": ["24px", { lineHeight: "32px", fontWeight: "600" }],
                        "label-md": ["14px", { lineHeight: "20px", letterSpacing: "0.05em", fontWeight: "500" }]
                    },
                    boxShadow: { "soft": "0 10px 40px -10px rgba(0,0,0,0.05)" }
                }
            }
        }
    </script>

    <div class="max-w-7xl mx-auto space-y-6" style="font-family:Inter">

        <!-- HEADER -->
        <header class="flex flex-col md:flex-row justify-between items-start md:items-center gap-4 fade-in">
            <div class="flex items-center gap-4">
                <button type="button" onclick="toggleSidebar()" class="hidden md:flex p-2 rounded-full hover:bg-surface-variant transition-colors text-on-surface-variant" title="Toggle Sidebar">
                    <span class="material-symbols-outlined">menu</span>
                </button>
                <div>
                    <h2 class="text-3xl md:text-number-xl font-bold tracking-tight relative inline-block" style="color:#00687b">
                        Gesti&#243;n de Inventario
                        <span class="absolute -bottom-2 left-0 w-1/3 h-1.5 rounded-full opacity-50" style="background:#00687b"></span>
                    </h2>
                    <p class="text-body-md text-on-surface-variant mt-4">Overview and registration of equipment</p>
                </div>
            </div>
        </header>

        <!-- DASHBOARD -->
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
            <div class="bg-surface-container-lowest rounded-2xl p-6 shadow-soft relative overflow-hidden group slide-up-delay-1 border border-outline-variant/10 hover:-translate-y-1 hover:shadow-lg transition-all duration-300">
                <div class="absolute right-0 top-0 w-32 h-32 bg-secondary/5 rounded-bl-full -mr-8 -mt-8 transition-transform group-hover:scale-110"></div>
                <div class="flex justify-between items-start relative z-10">
                    <div>
                        <p class="text-label-md font-label-md text-on-surface-variant uppercase tracking-wider">Total Equipos</p>
                        <asp:Label ID="lblTotalEquipos" runat="server" CssClass="text-number-xl font-number-xl text-secondary mt-2 block" Text="0"></asp:Label>
                    </div>
                    <div class="w-12 h-12 rounded-full bg-secondary/10 flex items-center justify-center text-secondary icon-float">
                        <span class="material-symbols-outlined">devices</span>
                    </div>
                </div>
                <div class="mt-4 flex items-center gap-2 text-sm">
                    <span class="bg-green-100 text-green-700 px-2 py-0.5 rounded-md flex items-center text-xs font-semibold">
                        <span class="material-symbols-outlined text-[14px] mr-1">trending_up</span> +12%
                    </span>
                    <span class="text-on-surface-variant">vs last month</span>
                </div>
            </div>
            <div class="bg-surface-container-lowest rounded-2xl p-6 shadow-soft relative overflow-hidden group slide-up-delay-2 border border-outline-variant/10 hover:-translate-y-1 hover:shadow-lg transition-all duration-300">
                <div class="absolute right-0 top-0 w-32 h-32 bg-error/5 rounded-bl-full -mr-8 -mt-8 transition-transform group-hover:scale-110"></div>
                <div class="flex justify-between items-start relative z-10">
                    <div>
                        <p class="text-label-md font-label-md text-on-surface-variant uppercase tracking-wider">En Reparaci&#243;n</p>
                        <asp:Label ID="lblEnReparacion" runat="server" CssClass="text-number-xl font-number-xl text-error mt-2 block" Text="0"></asp:Label>
                    </div>
                    <div class="w-12 h-12 rounded-full bg-error/10 flex items-center justify-center text-error icon-float" style="animation-delay:.5s">
                        <span class="material-symbols-outlined">build</span>
                    </div>
                </div>
                <div class="mt-4 flex items-center gap-2 text-sm">
                    <span class="bg-red-100 text-red-700 px-2 py-0.5 rounded-md flex items-center text-xs font-semibold">
                        <span class="material-symbols-outlined text-[14px] mr-1">trending_up</span> +2
                    </span>
                    <span class="text-on-surface-variant">requires attention</span>
                </div>
            </div>
            <div class="bg-surface-container-lowest rounded-2xl p-6 shadow-soft relative overflow-hidden group slide-up-delay-3 border border-outline-variant/10 hover:-translate-y-1 hover:shadow-lg transition-all duration-300">
                <div class="absolute right-0 top-0 w-32 h-32 bg-primary/5 rounded-bl-full -mr-8 -mt-8 transition-transform group-hover:scale-110"></div>
                <div class="flex justify-between items-start relative z-10">
                    <div>
                        <p class="text-label-md font-label-md text-on-surface-variant uppercase tracking-wider">Valor Total Inventario</p>
                        <asp:Label ID="lblValorTotal" runat="server" CssClass="text-headline-md font-headline-md text-primary mt-2 block" Text="$0.00"></asp:Label>
                    </div>
                    <div class="w-12 h-12 rounded-full bg-primary/10 flex items-center justify-center text-primary icon-float" style="animation-delay:1s">
                        <span class="material-symbols-outlined">payments</span>
                    </div>
                </div>
                <div class="mt-4 flex items-center gap-2 text-sm">
                    <span class="bg-green-100 text-green-700 px-2 py-0.5 rounded-md flex items-center text-xs font-semibold">
                        <span class="material-symbols-outlined text-[14px] mr-1">trending_up</span> +5.4%
                    </span>
                    <span class="text-on-surface-variant">vs last year</span>
                </div>
            </div>
        </div>

        <!-- FORMULARIO -->
        <div id="seccion-formulario" class="bg-surface-container-lowest rounded-2xl p-8 shadow-soft border border-outline-variant/10 slide-up-delay-4 hover:shadow-lg transition-shadow duration-300">
            <div class="flex justify-between items-center mb-8">
                <div class="flex items-center gap-3">
                    <div class="w-10 h-10 rounded-xl bg-primary/10 flex items-center justify-center text-primary">
                        <span class="material-symbols-outlined">inventory_2</span>
                    </div>
                    <asp:Label ID="lblFormularioTitulo" runat="server" CssClass="text-headline-md font-headline-md text-on-surface" Text="Registrar Nuevo Equipo"></asp:Label>
                </div>
                <span class="material-symbols-outlined text-outline">post_add</span>
            </div>
            <asp:HiddenField ID="hfIdEdit" runat="server" Value="" />
            <asp:HiddenField ID="hfIdDelete" runat="server" Value="" />
            <asp:Label ID="lblMensaje" runat="server" CssClass="block mb-4" Visible="false"></asp:Label>
            <div class="space-y-8">
                <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
                    <div class="space-y-2">
                        <label class="text-label-md font-label-md text-on-surface flex items-center gap-2"><span class="material-symbols-outlined text-[18px] text-outline">qr_code</span>C&#243;digo Activo</label>
                        <asp:TextBox ID="txtCodigo" runat="server" CssClass="w-full bg-surface-bright border border-outline-variant/30 rounded-xl px-4 py-3 text-body-md focus:bg-white focus:outline-none focus:ring-2 focus:ring-primary/20 focus:border-primary transition-all shadow-sm" placeholder="Ej. EQ-2024-001" MaxLength="20"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvCodigo" runat="server" ControlToValidate="txtCodigo" Text="El c&#243;digo es obligatorio" ErrorMessage="El c&#243;digo es obligatorio" CssClass="text-red-600 text-xs" Display="Dynamic" ValidationGroup="vgGuardar"></asp:RequiredFieldValidator>
                    </div>
                    <div class="space-y-2">
                        <label class="text-label-md font-label-md text-on-surface flex items-center gap-2"><span class="material-symbols-outlined text-[18px] text-outline">badge</span>Nombre Equipo</label>
                        <asp:TextBox ID="txtNombre" runat="server" CssClass="w-full bg-surface-bright border border-outline-variant/30 rounded-xl px-4 py-3 text-body-md focus:bg-white focus:outline-none focus:ring-2 focus:ring-primary/20 focus:border-primary transition-all shadow-sm" placeholder="Ej. Laptop Dell XPS" MaxLength="100"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvNombre" runat="server" ControlToValidate="txtNombre" Text="El nombre es obligatorio" ErrorMessage="El nombre es obligatorio" CssClass="text-red-600 text-xs" Display="Dynamic" ValidationGroup="vgGuardar"></asp:RequiredFieldValidator>
                    </div>
                    <div class="space-y-2">
                        <label class="text-label-md font-label-md text-on-surface flex items-center gap-2"><span class="material-symbols-outlined text-[18px] text-outline">category</span>Categor&#237;a</label>
                        <div class="relative">
                            <asp:DropDownList ID="ddlCategoria" runat="server" CssClass="w-full bg-surface-bright border border-outline-variant/30 rounded-xl px-4 py-3 text-body-md appearance-none focus:bg-white focus:outline-none focus:ring-2 focus:ring-primary/20 focus:border-primary transition-all shadow-sm">
                                <asp:ListItem Text="Seleccionar..." Value="" />
                                <asp:ListItem Text="Hardware" Value="Hardware" />
                                <asp:ListItem Text="Software" Value="Software" />
                                <asp:ListItem Text="Redes" Value="Redes" />
                                <asp:ListItem Text="Perifericos" Value="Periféricos" />
                                <asp:ListItem Text="Telecomunicaciones" Value="Telecomunicaciones" />
                                <asp:ListItem Text="Mobiliario" Value="Mobiliario" />
                                <asp:ListItem Text="Otros" Value="Otros" />
                            </asp:DropDownList>
                            <span class="material-symbols-outlined absolute right-4 top-1/2 -translate-y-1/2 text-outline pointer-events-none">expand_more</span>
                        </div>
                        <asp:RequiredFieldValidator ID="rfvCategoria" runat="server" ControlToValidate="ddlCategoria" Text="Seleccione una categor&#237;a" ErrorMessage="Seleccione una categor&#237;a" CssClass="text-red-600 text-xs" Display="Dynamic" InitialValue="" ValidationGroup="vgGuardar"></asp:RequiredFieldValidator>
                    </div>
                    <div class="space-y-2">
                        <label class="text-label-md font-label-md text-on-surface flex items-center gap-2"><span class="material-symbols-outlined text-[18px] text-outline">info</span>Estado</label>
                        <div class="relative">
                            <asp:DropDownList ID="ddlEstado" runat="server" CssClass="w-full bg-surface-bright border border-outline-variant/30 rounded-xl px-4 py-3 text-body-md appearance-none focus:bg-white focus:outline-none focus:ring-2 focus:ring-primary/20 focus:border-primary transition-all shadow-sm">
                                <asp:ListItem Text="Seleccionar..." Value="" />
                                <asp:ListItem Text="Disponible" Value="Disponible" />
                                <asp:ListItem Text="En Reparacion" Value="En Reparacion" />
                                <asp:ListItem Text="Dado de Baja" Value="Dado de Baja" />
                            </asp:DropDownList>
                            <span class="material-symbols-outlined absolute right-4 top-1/2 -translate-y-1/2 text-outline pointer-events-none">expand_more</span>
                        </div>
                        <asp:RequiredFieldValidator ID="rfvEstado" runat="server" ControlToValidate="ddlEstado" Text="Seleccione un estado" ErrorMessage="Seleccione un estado" CssClass="text-red-600 text-xs" Display="Dynamic" InitialValue="" ValidationGroup="vgGuardar"></asp:RequiredFieldValidator>
                    </div>
                    <div class="space-y-2">
                        <label class="text-label-md font-label-md text-on-surface flex items-center gap-2"><span class="material-symbols-outlined text-[18px] text-outline">numbers</span>Cantidad</label>
                        <asp:TextBox ID="txtCantidad" runat="server" CssClass="w-full bg-surface-bright border border-outline-variant/30 rounded-xl px-4 py-3 text-body-md focus:bg-white focus:outline-none focus:ring-2 focus:ring-primary/20 focus:border-primary transition-all shadow-sm" TextMode="SingleLine" MaxLength="11" placeholder="0" onkeypress="return (event.charCode >= 48 && event.charCode <= 57)"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvCantidad" runat="server" ControlToValidate="txtCantidad" Text="La cantidad es obligatoria" ErrorMessage="La cantidad es obligatoria" CssClass="text-red-600 text-xs" Display="Dynamic" ValidationGroup="vgGuardar"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revCantidad" runat="server" ControlToValidate="txtCantidad" Text="Solo n&#250;meros (m&#225;x. 11 d&#237;gitos)" ErrorMessage="La cantidad solo puede contener numeros (max. 11 digitos)" CssClass="text-red-600 text-xs" Display="Dynamic" ValidationExpression="^\d{1,11}$" ValidationGroup="vgGuardar"></asp:RegularExpressionValidator>
                        <asp:CompareValidator ID="cvCantidad" runat="server" ControlToValidate="txtCantidad" Text="Debe ser mayor a 0" ErrorMessage="La cantidad debe ser mayor a 0" CssClass="text-red-600 text-xs" Display="Dynamic" Operator="GreaterThan" Type="Integer" ValueToCompare="0" ValidationGroup="vgGuardar"></asp:CompareValidator>
                    </div>
                    <div class="space-y-2">
                        <label class="text-label-md font-label-md text-on-surface flex items-center gap-2"><span class="material-symbols-outlined text-[18px] text-outline">payments</span>Precio Estimado ($)</label>
                        <div class="relative">
                            <span class="absolute left-4 top-1/2 -translate-y-1/2 text-on-surface-variant font-medium">$</span>
                            <asp:TextBox ID="txtPrecio" runat="server" CssClass="w-full bg-surface-bright border border-outline-variant/30 rounded-xl pl-8 pr-4 py-3 text-body-md focus:bg-white focus:outline-none focus:ring-2 focus:ring-primary/20 focus:border-primary transition-all shadow-sm" placeholder="0.00" MaxLength="11" onkeypress="if(event.charCode===46&amp;&amp;this.value.indexOf('.')>=1)return false;return(event.charCode>=48&amp;&amp;event.charCode<=57)||event.charCode===46"></asp:TextBox>
                        </div>
                        <asp:RequiredFieldValidator ID="rfvPrecio" runat="server" ControlToValidate="txtPrecio" Text="El precio es obligatorio" ErrorMessage="El precio es obligatorio" CssClass="text-red-600 text-xs" Display="Dynamic" ValidationGroup="vgGuardar"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revPrecio" runat="server" ControlToValidate="txtPrecio" Text="Formato: 1234 o 1234.56" ErrorMessage="Formato invalido. Use: 1234 o 1234.56" CssClass="text-red-600 text-xs" Display="Dynamic" ValidationExpression="^\d{1,8}(\.\d{1,2})?$" ValidationGroup="vgGuardar"></asp:RegularExpressionValidator>
                        <asp:CompareValidator ID="cvPrecio" runat="server" ControlToValidate="txtPrecio" Text="Debe ser mayor a cero" ErrorMessage="El precio debe ser mayor a cero" CssClass="text-red-600 text-xs" Display="Dynamic" Operator="GreaterThan" Type="Double" ValueToCompare="0" ValidationGroup="vgGuardar"></asp:CompareValidator>
                    </div>
                </div>
                <div class="pt-8 flex items-center justify-end gap-4 border-t border-outline-variant/10 mt-4">
                    <asp:Button ID="btnCancelar" runat="server" Text="Cancelar" CssClass="px-8 py-3 rounded-xl text-on-surface-variant font-semibold border border-outline-variant/30 hover:bg-surface-variant transition-all bg-transparent active:scale-95" CausesValidation="false" />
                    <asp:Button ID="btnGuardar" runat="server" Text="Guardar Equipo" CssClass="px-10 py-3 rounded-xl text-on-primary font-semibold hover:opacity-90 transition-all shadow-md active:scale-95 hover:shadow-lg" Style="background-color:#00687b" ValidationGroup="vgGuardar" />
                </div>
            </div>
        </div>

        <!-- BUSQUEDA Y FILTROS -->
        <div class="bg-surface-container-lowest rounded-2xl p-6 shadow-soft border border-outline-variant/10 flex flex-col md:flex-row justify-between items-center gap-4 mb-6">
            <div class="relative w-full md:max-w-md">
                <span class="material-symbols-outlined absolute left-4 top-1/2 -translate-y-1/2 text-outline">search</span>
                <asp:TextBox ID="txtBusqueda" runat="server" CssClass="w-full bg-surface-bright border border-outline-variant/30 rounded-xl py-2.5 pl-12 pr-4 text-body-md focus:outline-none focus:ring-2 focus:ring-primary/20 focus:border-primary transition-all placeholder:text-outline" placeholder="Buscar por nombre, codigo..."></asp:TextBox>
            </div>
            <div class="flex gap-2 w-full md:w-auto overflow-x-auto pb-2 md:pb-0 items-center">
                <!-- Filtro Categoria -->
                <div class="filter-dropdown" id="ddCategoria">
                    <button type="button" class="filter-btn" onclick="toggleDropdown('ddCategoria')">
                        <span class="material-symbols-outlined text-[18px]">category</span> Categor&#237;a <span class="material-symbols-outlined text-[18px]">expand_more</span>
                    </button>
                    <div class="filter-dropdown-content" id="ddCategoriaContent">
                        <div class="filter-dropdown-item" onclick="selectFilter('<%= ddlFiltroCategoria.ClientID %>', '', this)">Todas</div>
                        <div class="filter-dropdown-item" onclick="selectFilter('<%= ddlFiltroCategoria.ClientID %>', 'Hardware', this)">Hardware</div>
                        <div class="filter-dropdown-item" onclick="selectFilter('<%= ddlFiltroCategoria.ClientID %>', 'Software', this)">Software</div>
                        <div class="filter-dropdown-item" onclick="selectFilter('<%= ddlFiltroCategoria.ClientID %>', 'Redes', this)">Redes</div>
                        <div class="filter-dropdown-item" onclick="selectFilter('<%= ddlFiltroCategoria.ClientID %>', 'Periféricos', this)">Perif&#233;ricos</div>
                        <div class="filter-dropdown-item" onclick="selectFilter('<%= ddlFiltroCategoria.ClientID %>', 'Telecomunicaciones', this)">Telecomunicaciones</div>
                        <div class="filter-dropdown-item" onclick="selectFilter('<%= ddlFiltroCategoria.ClientID %>', 'Mobiliario', this)">Mobiliario</div>
                        <div class="filter-dropdown-item" onclick="selectFilter('<%= ddlFiltroCategoria.ClientID %>', 'Otros', this)">Otros</div>
                    </div>
                </div>
                <!-- Filtro Estado -->
                <div class="filter-dropdown" id="ddEstado">
                    <button type="button" class="filter-btn" onclick="toggleDropdown('ddEstado')">
                        <span class="material-symbols-outlined text-[18px]">sell</span> Estado <span class="material-symbols-outlined text-[18px]">expand_more</span>
                    </button>
                    <div class="filter-dropdown-content" id="ddEstadoContent">
                        <div class="filter-dropdown-item" onclick="selectFilter('<%= ddlFiltroEstado.ClientID %>', '', this)">Todos</div>
                        <div class="filter-dropdown-item" onclick="selectFilter('<%= ddlFiltroEstado.ClientID %>', 'Disponible', this)">Disponible</div>
                        <div class="filter-dropdown-item" onclick="selectFilter('<%= ddlFiltroEstado.ClientID %>', 'En Reparacion', this)">En Reparacion</div>
                        <div class="filter-dropdown-item" onclick="selectFilter('<%= ddlFiltroEstado.ClientID %>', 'Dado de Baja', this)">Dado de Baja</div>
                    </div>
                </div>
                <asp:Button ID="btnBuscar" runat="server" Text="Buscar" CssClass="hidden" CausesValidation="false" />
                <asp:Button ID="btnLimpiar" runat="server" Text="Limpiar" CssClass="hidden" CausesValidation="false" />
                <asp:HiddenField ID="ddlFiltroCategoria" runat="server" Value="" />
                <asp:HiddenField ID="ddlFiltroEstado" runat="server" Value="" />
            </div>
        </div>

        <!-- GRIDVIEW -->
        <div id="seccion-tabla" class="bg-surface-container-lowest rounded-2xl shadow-soft border border-outline-variant/10 overflow-hidden slide-up-delay-5">
            <div class="overflow-x-auto">
                <asp:GridView ID="gvEquipos" runat="server" CssClass="w-full text-left border-collapse" AutoGenerateColumns="False" DataKeyNames="id"
                    OnRowEditing="gvEquipos_RowEditing"
                    OnRowDeleting="gvEquipos_RowDeleting"
                    OnRowDataBound="gvEquipos_RowDataBound"
                    EmptyDataText="No se encontraron equipos registrados."
                    GridLines="None" AllowPaging="False">
                    <HeaderStyle CssClass="border-b border-outline-variant" BackColor="Transparent" />
                    <RowStyle CssClass="table-row" />
                    <EmptyDataRowStyle CssClass="py-8 px-6 text-center text-on-surface-variant" />
                    <Columns>
                        <asp:BoundField DataField="id" HeaderText="ID" ReadOnly="true" Visible="false" />
                        <asp:TemplateField HeaderText="EQUIPO">
                            <HeaderStyle CssClass="py-4 px-6 text-label-md font-semibold text-on-surface-variant uppercase tracking-wider" />
                            <ItemStyle CssClass="py-4 px-6" />
                            <ItemTemplate>
                                <div class="flex items-center gap-3">
                                    <div class="w-10 h-10 rounded-lg bg-surface-container flex items-center justify-center text-outline">
                                        <span class="material-symbols-outlined" id="iconoEquipo" runat="server">computer</span>
                                    </div>
                                    <div>
                                        <p class="font-semibold text-on-surface"><%# Eval("nombre_equipo") %></p>
                                        <p class="text-xs text-on-surface-variant">SN: <%# Eval("codigo_activo") %></p>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="CATEGOR&#205;A">
                            <HeaderStyle CssClass="py-4 px-6 text-label-md font-semibold text-on-surface-variant uppercase tracking-wider" />
                            <ItemStyle CssClass="py-4 px-6" />
                            <ItemTemplate><%# Eval("categoria") %></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="ESTADO">
                            <HeaderStyle CssClass="py-4 px-6 text-label-md font-semibold text-on-surface-variant uppercase tracking-wider" />
                            <ItemStyle CssClass="py-4 px-6" />
                            <ItemTemplate>
                                <span id="badgeEstado" runat="server" class="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-md text-xs font-semibold">
                                    <span class="w-1.5 h-1.5 rounded-full"></span>
                                    <%# Eval("estado") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="PRECIO EST.">
                            <HeaderStyle CssClass="py-4 px-6 text-label-md font-semibold text-on-surface-variant uppercase tracking-wider text-right" />
                            <ItemStyle CssClass="py-4 px-6 text-right font-medium" />
                            <ItemTemplate>$<%# Eval("precio_estimado", "{0:N2}") %></ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="ACCIONES">
                            <HeaderStyle CssClass="py-4 px-6 text-label-md font-semibold text-on-surface-variant uppercase tracking-wider text-center" />
                            <ItemStyle CssClass="py-4 px-6 text-center" />
                            <ItemTemplate>
                                <div class="flex items-center justify-center gap-2">
                                    <asp:LinkButton ID="btnEditar" runat="server" CommandName="Edit" CssClass="p-1.5 text-on-surface-variant hover:text-primary rounded-md hover:bg-surface-container transition-colors" ToolTip="Editar">
                                        <span class="material-symbols-outlined text-[20px]">edit</span>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnEliminar" runat="server" CommandName="Delete" CommandArgument='<%# Eval("id") %>' OnClientClick="return showDeleteModal(this);" CssClass="p-1.5 text-on-surface-variant hover:text-error rounded-md hover:bg-error/10 transition-colors" ToolTip="Eliminar">
                                        <span class="material-symbols-outlined text-[20px]">delete</span>
                                    </asp:LinkButton>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
            <!-- PAGINACION -->
            <div class="p-4 border-t border-outline-variant/10 flex items-center justify-between bg-surface-bright/30">
                <asp:Label ID="lblPaginacion" runat="server" CssClass="text-label-md text-on-surface-variant" Text="Mostrando 0 de 0 registros"></asp:Label>
                <div class="flex items-center gap-1">
                    <asp:Button ID="btnPaginaAnterior" runat="server" Text="&#8249;" CssClass="pagination-btn" OnClick="btnPaginaAnterior_Click" CausesValidation="false" />
                    <asp:Repeater ID="rptPaginacion" runat="server">
                        <ItemTemplate>
                            <asp:Button ID="btnPagina" runat="server" Text='<%# Eval("Texto") %>' CssClass='<%# Eval("CssClase") %>' CommandArgument='<%# Eval("Numero") %>' OnClick="btnPagina_Click" CausesValidation="false" />
                        </ItemTemplate>
                    </asp:Repeater>
                    <asp:Button ID="btnPaginaSiguiente" runat="server" Text="&#8250;" CssClass="pagination-btn" OnClick="btnPaginaSiguiente_Click" CausesValidation="false" />
                </div>
            </div>
        </div>

    </div>

    <script type="text/javascript">
        function toggleDropdown(id) {
            var dd = document.getElementById(id);
            var content = dd.querySelector('.filter-dropdown-content');
            var btn = dd.querySelector('.filter-btn');
            var allDropdowns = document.querySelectorAll('.filter-dropdown-content');
            allDropdowns.forEach(function(d) {
                if (d !== content) d.classList.remove('show');
            });
            if (content.classList.contains('show')) {
                content.classList.remove('show');
            } else {
                var rect = btn.getBoundingClientRect();
                content.style.top = (rect.bottom + 4) + 'px';
                content.style.left = rect.left + 'px';
                content.classList.add('show');
            }
        }
        function selectFilter(hiddenFieldId, value, element) {
            var hf = document.getElementById(hiddenFieldId);
            if (hf) hf.value = value;
            var parent = element.closest('.filter-dropdown-content');
            parent.querySelectorAll('.filter-dropdown-item').forEach(function(item) { item.classList.remove('selected'); });
            element.classList.add('selected');
            parent.classList.remove('show');
            __doPostBack('', '');
        }
        document.addEventListener('click', function(e) {
            if (!e.target.closest('.filter-dropdown')) {
                document.querySelectorAll('.filter-dropdown-content').forEach(function(d) { d.classList.remove('show'); });
            }
        });
        var deleteTargetId = '';
        function showDeleteModal(btn) {
            var row = btn.closest('tr');
            if (!row) return false;
            var nombreCell = row.querySelector('p.font-semibold');
            var nombre = nombreCell ? nombreCell.textContent.trim() : 'este equipo';
            document.getElementById('deleteModalNombre').textContent = nombre;
            deleteTargetId = row.getAttribute('data-id') || '';
            document.getElementById('<%= hfIdDelete.ClientID %>').value = deleteTargetId;
            document.getElementById('deleteModal').classList.add('active');
            return false;
        }
        function confirmDelete() {
            closeDeleteModal();
            __doPostBack('<%= btnEliminarConfirmado.UniqueID %>', '');
        }
        function closeDeleteModal() {
            document.getElementById('deleteModal').classList.remove('active');
        }
        function applyFieldStyles() {
            var validators = document.querySelectorAll('[id$="rfvCodigo"],[id$="rfvNombre"],[id$="rfvCategoria"],[id$="rfvEstado"],[id$="rfvCantidad"],[id$="revCantidad"],[id$="cvCantidad"],[id$="rfvPrecio"],[id$="revPrecio"],[id$="cvPrecio"]');
            var fields = {};
            validators.forEach(function(v) {
                var ctrlId = v.getAttribute('controltovalidate');
                if (ctrlId && !fields[ctrlId]) fields[ctrlId] = [];
                fields[ctrlId].push(v);
            });
            for (var ctrlId in fields) {
                var input = document.getElementById(ctrlId);
                if (!input) continue;
                var hasError = false;
                fields[ctrlId].forEach(function(v) {
                    if (v.style.visibility !== 'hidden') hasError = true;
                });
                if (hasError) {
                    input.classList.add('input-error');
                    input.classList.remove('field-valid');
                } else {
                    input.classList.remove('input-error');
                    if (input.value.trim() !== '') input.classList.add('field-valid');
                }
            }
        }
        var origValidatorValidate = typeof ValidatorValidate === 'function' ? ValidatorValidate : null;
        if (origValidatorValidate) {
            ValidatorValidate = function(val, source, event) {
                origValidatorValidate(val, source, event);
                applyFieldStyles();
            };
        }
        var origValidatorReset = typeof ValidatorReset === 'function' ? ValidatorReset : null;
        if (origValidatorReset) {
            ValidatorReset = function(val) {
                origValidatorReset(val);
                applyFieldStyles();
            };
        }
        document.addEventListener('DOMContentLoaded', function() {
            var inputs = document.querySelectorAll('[id$="txtCodigo"],[id$="txtNombre"],[id$="ddlCategoria"],[id$="ddlEstado"],[id$="txtCantidad"],[id$="txtPrecio"]');
            inputs.forEach(function(input) {
                input.addEventListener('blur', function() { setTimeout(applyFieldStyles, 10); });
                input.addEventListener('input', function() { setTimeout(applyFieldStyles, 10); });
                input.addEventListener('change', function() { setTimeout(applyFieldStyles, 10); });
            });
            setTimeout(applyFieldStyles, 100);
            if (typeof Sys !== 'undefined' && Sys.WebForms && Sys.WebForms.PageRequestManager) {
                Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function() { setTimeout(applyFieldStyles, 100); });
            }
        });
    </script>

    <!-- MODAL CONFIRMACIÓN ELIMINACIÓN -->
    <div id="deleteModal" class="modal-overlay" onclick="if(event.target===this)closeDeleteModal()">
        <div class="modal-box">
            <div class="flex items-center gap-4 mb-6">
                <div class="w-14 h-14 rounded-full bg-red-50 flex items-center justify-center flex-shrink-0">
                    <span class="material-symbols-outlined text-red-600" style="font-size:32px">delete_forever</span>
                </div>
                <div>
                    <h3 class="text-lg font-semibold text-gray-900">Eliminar Equipo</h3>
                    <p class="text-sm text-gray-500 mt-1">Esta acci&oacute;n no se puede deshacer</p>
                </div>
            </div>
            <div class="bg-gray-50 rounded-xl p-4 mb-6 border border-gray-100">
                <p class="text-sm text-gray-700">&iquest;Est&#225;s seguro de que deseas eliminar el equipo <strong id="deleteModalNombre" class="text-gray-900"></strong>?</p>
            </div>
            <div class="flex gap-3 justify-end">
                <button type="button" onclick="closeDeleteModal()" class="px-5 py-2.5 rounded-xl text-sm font-semibold text-gray-700 border border-gray-200 hover:bg-gray-100 transition-colors">Cancelar</button>
                <button type="button" onclick="confirmDelete()" class="px-5 py-2.5 rounded-xl text-sm font-semibold text-white bg-red-600 hover:bg-red-700 shadow-md hover:shadow-lg transition-all active:scale-95">Eliminar</button>
            </div>
        </div>
    </div>
    <asp:LinkButton ID="btnEliminarConfirmado" runat="server" OnClick="btnEliminarConfirmado_Click" CausesValidation="false" />

</asp:Content>
