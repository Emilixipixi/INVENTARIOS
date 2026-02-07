-- =============================================
-- TABLA: categorias 
-- =============================================

drop table if exists categorias;
create table categorias(
   codigo_cat serial not null,
   nombre varchar(100) not null,
   categoria_padre int,
   constraint categorias_pk primary key (codigo_cat),
   constraint categorias_fk foreign key  (categoria_padre)
   references categorias(codigo_cat)
);

insert  into categorias (nombre,categoria_padre)
values('Materia Prima', null);
insert  into categorias (nombre,categoria_padre)
values('Proteina', 1);
insert  into categorias (nombre,categoria_padre)
values('Salsas', 1);
insert  into categorias (nombre,categoria_padre)
values('Punto de Venta', null);
insert  into categorias (nombre,categoria_padre)
values('Bebidas', 4);
insert  into categorias (nombre,categoria_padre)
values('Con Alcohol', 5);
insert  into categorias (nombre,categoria_padre)
values('Sin Alcohol', 5);



select * from categorias


-- =============================================
-- TABLA: categorias_udm
-- =============================================


drop table if exists categorias_udm;
create table categorias_udm(
   codigo_categorias_udm char(1),
   nombre varchar(100) not null,
   constraint categorias_udm_pk primary key (codigo_categorias_udm)
);

insert  into categorias_udm (codigo_categorias_udm,nombre)
values('U', 'Unidades');
insert  into categorias_udm (codigo_categorias_udm,nombre)
values('V', 'Volumen');
insert  into categorias_udm (codigo_categorias_udm,nombre)
values('P', 'Peso');


select * from categorias_udm

-- =============================================
-- TABLA: unidades_de_medida
-- =============================================


drop table if exists unidades_de_medida;
create table unidades_de_medida(
   codigo_udm char(2),
   descripcion varchar(100) not null,
   categoria_udm char(1) not null,
   constraint codigo_udm_pk primary key (codigo_udm),
   constraint categoria_udm_fk foreign key (categoria_udm)
   references categorias_udm(codigo_categorias_udm)
   

);

insert  into unidades_de_medida (codigo_udm,descripcion,categoria_udm)
values('ml', 'mililitros','V');
insert  into unidades_de_medida (codigo_udm,descripcion,categoria_udm)
values('l', 'litros','V');
insert  into unidades_de_medida (codigo_udm,descripcion,categoria_udm)
values('u', 'unidad','U');
insert  into unidades_de_medida (codigo_udm,descripcion,categoria_udm)
values('d', 'docena','U');
insert  into unidades_de_medida (codigo_udm,descripcion,categoria_udm)
values('g','gramos','P');
insert into unidades_de_medida (codigo_udm, descripcion, categoria_udm)
values('kg', 'kilogramos', 'P');
insert into unidades_de_medida (codigo_udm, descripcion, categoria_udm)
values('mg', 'miligramos', 'P');


select * from unidades_de_medida


-- =============================================
-- TABLA: productos
-- =============================================

drop table if exists productos;
create table productos( 
  codigo_producto char(10),
  nombre varchar (100) not null,
  UDM char(2) not null,
  precio_venta money,
  tiene_IVA boolean,
  coste money,
  categoria int not null,
  
  constraint producto_pk primary key (codigo_producto),
  constraint productos_udm_fk foreign key (UDM)
  references unidades_de_medida(codigo_udm),
  constraint productos_categoria_fk foreign key (categoria)
  references categorias(codigo_cat)
  
);
insert into productos(codigo_producto,nombre,UDM,precio_venta,tiene_IVA,coste,categoria)
values ('0000000001','Coca cola pequeña','u',0.5804,'true',0.3729,7);
insert into productos(codigo_producto,nombre,UDM,precio_venta,tiene_IVA,coste,categoria)
values ('0000000002','Salsa de tomate','kg',0.95,'true',0.8736,3);
insert into productos(codigo_producto,nombre,UDM,precio_venta,tiene_IVA,coste,categoria)
values ('0000000003','Mostaza','kg',0.95,'true',0.89,3);
insert into productos(codigo_producto,nombre,UDM,precio_venta,tiene_IVA,coste,categoria)
values ('0000000004','Fuze Tea','u',0.8,'true',0.7,7);
select * from productos




-- =============================================
-- TABLA: tipo de documentos
-- =============================================





drop table if exists tipo_de_documento;
create table tipo_de_documento(
  codigo char(1),
  descripcion varchar(50),
  constraint tipo_de_documento_pk primary key (codigo)
);
insert into tipo_de_documento(codigo,descripcion)
values('C','CEDULA');
insert into tipo_de_documento(codigo,descripcion)
values('R','RUC');

select * from tipo_de_documento




-- =============================================
-- TABLA: proveedores
-- =============================================

drop table if exists proveedores;
create table proveedores(
  identificador varchar(50),
  tipo_de_documento varchar(1),
  nombre varchar(100),
  telefono varchar(50),
  correo varchar(100),
  direccion varchar(100),
  constraint proveedores_pk primary key(identificador),
  constraint tipo_de_documento_fk foreign key (tipo_de_documento)
  references tipo_de_documento(codigo)
);	

insert into proveedores(identificador,tipo_de_documento,nombre,telefono,correo,direccion)
values (172285747,'C','Santiago Mosquera',0992920306,'zantycb89@gmail.com','Cumbayork');
insert into proveedores(identificador,tipo_de_documento,nombre,telefono,correo,direccion)
values (172285747001,'R','Snacks SA',0992920398,'snacks@gmail.com','La Tola');

select * from proveedores


-- =============================================
-- TABLA: estados_pedido
-- =============================================

drop table if exists estados_pedido;
create table estados_pedido(
  codigo char(1),
  descripcion varchar(50) not null,
  constraint estados_pedido_pk primary key (codigo)
);

insert into estados_pedido(codigo,descripcion)
values('P','Pendiente');

insert into estados_pedido(codigo,descripcion)
values('R','Recibido');

insert into estados_pedido(codigo,descripcion)
values('C','Cancelado');

select * from estados_pedido;

-- =============================================
-- TABLA: cabecera pedido
-- =============================================

drop table if exists cabecera_pedido;
create table cabecera_pedido(
  numero serial,
  proveedor varchar(50) not null,
  fecha date not null,
  estado char(1) not null,
  constraint cabecera_pedido_pk primary key(numero),
  constraint cabecera_pedido_proveedor_fk foreign key (proveedor)
  references proveedores(identificador),
  constraint cabecera_pedido_estado_fk foreign key (estado)
  references estados_pedido(codigo)
);

insert into cabecera_pedido(proveedor,fecha,estado)
values ('172285747','2023-11-30','R');
insert into cabecera_pedido(proveedor,fecha,estado)
values ('172285747','2023-11-30','R');

select * from cabecera_pedido;




-- =============================================
-- TABLA: detalle pedido
-- =============================================

drop table if exists detalle_pedido;

create table detalle_pedido(
  codigo serial,
  cabecera_pedido int not null,
  producto char(10) not null,
  cantidad_solicitada int not null,
  subtotal money,
  cantidad_recibida int not null,
  constraint codigo_pk primary key(codigo),

  constraint cabecera_pedido_fk foreign key (cabecera_pedido)
  references cabecera_pedido(numero),

  constraint producto_fk foreign key (producto)
  references productos(codigo_producto)
);

insert into detalle_pedido (codigo,cabecera_pedido,producto,cantidad_solicitada,subtotal,cantidad_recibida)
values(1,1,'0000000001',100,37.29,100);
insert into detalle_pedido (codigo,cabecera_pedido,producto,cantidad_solicitada,subtotal,cantidad_recibida)
values(2,1,'0000000004',50,11.8,50);
insert into detalle_pedido (codigo,cabecera_pedido,producto,cantidad_solicitada,subtotal,cantidad_recibida)
values(3,2,'0000000001',10,3.73,10);

select * from detalle_pedido;


-- =============================================
-- TABLA: historial_stock
-- =============================================

drop table if exists historial_stock;

create table historial_stock(
  codigo serial,
  fecha timestamp without time zone not null default now(),
  referencia int not null, 
  producto char(10) not null,
  cantidad int not null,

  constraint historial_stock_pk primary key (codigo),
  
  constraint referencia_fk foreign key (referencia)
  references cabecera_pedido(numero),

  constraint producto_fk foreign key (producto)
  references productos(codigo_producto)
  
);

insert into historial_stock (codigo,fecha,referencia,producto,cantidad)
values(1,'2026/02/06 06:27',1,'0000000001',100);
insert into historial_stock (codigo,fecha,referencia,producto,cantidad)
values(2,'2026/02/06 06:27',1,'0000000004',50);
insert into historial_stock (codigo,fecha,referencia,producto,cantidad)
values(3,'2026/02/06 19:00',2,'0000000001',10);


select * from historial_stock;



-- =============================================
-- TABLA: cabecera_ventas
-- =============================================

drop table if exists cabecera_ventas;

create table cabecera_ventas(
  codigo serial,
  fecha timestamp without time zone not null default now(),
  total_sin_iva money not null default 0,
  iva money not null default 0,
  total money not null default 0,
  
  constraint cabecera_ventas_pk primary key (codigo)
);
insert into cabecera_ventas (codigo, fecha, total_sin_iva, iva, total)
values (1, '2023-11-20 20:00:00', 3.26, 0.39, 3.65);
select * from cabecera_ventas;
-- =============================================
-- TABLA: detalle_ventas
-- =============================================

drop table if exists detalle_ventas;
create table detalle_ventas(
  codigo serial,
  cabecera_ventas int not null,
  producto char(10) not null,
  cantidad int not null,
  precio_venta money not null,
  subtotal money not null,
  subtotal_iva money not null,

  constraint detalle_ventas_pk primary key (codigo),

  constraint detalle_ventas_cabecera_fk foreign key (cabecera_ventas)
  references cabecera_ventas(codigo),

  constraint detalle_ventas_producto_fk foreign key (producto)
  references productos(codigo_producto)
);
insert into detalle_ventas (codigo, cabecera_ventas, producto, cantidad, precio_venta, subtotal, subtotal_iva)
values (1, 1, '0000000001', 5, 0.58, 2.90, 3.25);

insert into detalle_ventas (codigo, cabecera_ventas, producto, cantidad, precio_venta, subtotal, subtotal_iva)
values (2, 1, '0000000004', 1, 0.36, 0.36, 0.40);
select * from detalle_ventas; 
