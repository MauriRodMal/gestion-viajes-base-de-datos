USE master

GO

if exists(Select * FROM SysDataBases WHERE name='GestionViajes')
BEGIN
	DROP DATABASE GestionViajes
END
go

CREATE DATABASE GestionViajes
go

USE GestionViajes
go

CREATE TABLE Compañias
(
	Nombre VARCHAR(20) PRIMARY KEY,
	Direccion VARCHAR(50) NOT NULL 
)
GO

CREATE TABLE Telefonos
(
	NomCompania VARCHAR (20) FOREIGN KEY REFERENCES Compañias(Nombre),
	Telefono VARCHAR (9) CHECK (Telefono LIKE '[2][0-9][0-9][0-9][0-9][0-9][0-9][0-9]' OR Telefono LIKE'[0][9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'),
	PRIMARY KEY(NomCompania, Telefono)
)
GO

CREATE TABLE Terminales
(
	Codigo CHAR(6) CHECK (Codigo NOT LIKE '%[^a-z]%' AND LEN(RTRIM(Codigo)) = 6) PRIMARY KEY,
	NombreCiudad VARCHAR (50) NOT NULL 
)

CREATE TABLE TerminalesInternacionales
(
	CodTermint CHAR(6) FOREIGN KEY REFERENCES Terminales(Codigo) PRIMARY KEY, 
	Pais VARCHAR(20) NOT NULL
)

GO

CREATE TABLE TerminalesNacionales
(
	CodTermnac CHAR(6)  FOREIGN KEY REFERENCES Terminales(Codigo) PRIMARY KEY, 
	Taxi BIT NOT NULL
)

GO

CREATE TABLE Viajes
(
	idViaje INT IDENTITY PRIMARY KEY,
	NomCompania VARCHAR(20) NOT NULL FOREIGN KEY REFERENCES compañias(Nombre),
	CodTerminal CHAR(6) NOT NULL FOREIGN KEY REFERENCES Terminales(Codigo),
	FechHorSalida DATETIME NOT NULL CHECK(FechHorSalida >= getdate()),
	FechHorLlegada DATETIME NOT NULL,
	CantPasajeros TINYINT NOT NULL CHECK (CantPasajeros >= 1 and CantPasajeros <= 50),
	Precio DECIMAL(10,3) NOT NULL CHECK (Precio >=0),
	Anden TINYINT NOT NULL CHECK (Anden <=35),
	CHECK (FechHorLlegada > FechHorSalida)	
)
GO

-----------------------------------------------------------------------------------------------------------------------------------------------------------------

INSERT Compañias Values('Mauricio sa','18 de julio 3690')
INSERT Compañias Values('Fabian sa','ejido 4526')
INSERT Compañias Values('Pedro sa','20 de febrero 6325')
INSERT Compañias Values('Juana sa', 'maldonado 6653')
insert into Compañias values('cot','Calle 1')
insert into Compañias values('copsa','Calle 1')
insert into Compañias values('turil','Calle 1')
insert into Compañias values('cynsa','Calle 1')

INSERT Telefonos Values('Mauricio sa', '092079985')
INSERT Telefonos Values('Mauricio sa', '096543256') 
INSERT Telefonos Values('Mauricio sa', '25463625') 
INSERT Telefonos Values('Fabian sa', '26135469')
INSERT Telefonos Values('Pedro sa', '098632596')
INSERT Telefonos Values('Juana sa', '25496365')
INSERT Telefonos Values('Juana sa', '096325698') 
insert into Telefonos values('cot','091222222')
insert into Telefonos values('cot','091333333')
insert into Telefonos values('cot','091444444')
insert into Telefonos values('cot','091555555')
insert into Telefonos values('copsa','091222223')
insert into Telefonos values('copsa','091222224')
insert into Telefonos values('copsa','091222225')
insert into Telefonos values('copsa','091222226')
insert into Telefonos values('turil','091222221')
insert into Telefonos values('cynsa','091222223')

INSERT Terminales Values('qwerty', 'Sao Pablo')
INSERT Terminales Values('asdfgh', 'Bogota')
INSERT Terminales Values('zxcvbn', 'Tacuarembo')
INSERT Terminales Values('poiuyt', 'Tacuarembo')
INSERT Terminales Values('lkjhgf', 'Florida')
insert into Terminales values('paycan','Canelones')
insert into Terminales values('payriv','Rivera')
insert into Terminales values('payroc','Rocha')
insert into Terminales values('paySal','Salto')
insert into Terminales values('paylav','Lavalleja')
insert into Terminales values('paytyt','Treinta y tres')
insert into Terminales values('payflo','Florida')
insert into Terminales values('paycol','Colonia')
insert into Terminales values('payMon','Montevideo')

insert into Terminales values('paybra','Calle 4')
insert into Terminales values('payarg','Calle 2')
insert into Terminales values('paychi','Calle 2')
insert into Terminales values('paypar','Calle 1')

INSERT TerminalesInternacionales Values('qwerty', 'Brasil')
INSERT TerminalesInternacionales Values('asdfgh', 'Colombia')
insert into TerminalesInternacionales values('paybra','Brasil')
insert into TerminalesInternacionales values('payarg','Argentina')
insert into TerminalesInternacionales values('paychi','Chile')
insert into TerminalesInternacionales values('paypar','Paraguay')

INSERT TerminalesNacionales Values('zxcvbn', 1)
INSERT TerminalesNacionales Values('poiuyt', 0)
INSERT TerminalesNacionales Values('lkjhgf', 0)
insert into TerminalesNacionales values('paycan',1)
insert into TerminalesNacionales values('payriv',1)
insert into TerminalesNacionales values('payroc',0)
insert into TerminalesNacionales values('paySal',0)
insert into TerminalesNacionales values('paylav',0)
insert into TerminalesNacionales values('paytyt',1)
insert into TerminalesNacionales values('payflo',1)
insert into TerminalesNacionales values('paycol',0)
insert into TerminalesNacionales values('payMon',1)

Set dateformat dmy 

INSERT Viajes Values('Mauricio sa', 'qwerty', '11/10/2027 10:00 ', '11/10/2027 12:00', 26, 6000, 24)
INSERT Viajes Values('Mauricio sa', 'qwerty', '11/10/2027 10:00', '11/10/2027 12:00', 34, 5000, 2)
INSERT Viajes Values('Fabian sa', 'asdfgh', '11/10/2027 11:00', '11/10/2027 13:00', 50, 956, 15)
INSERT Viajes Values('Pedro sa', 'zxcvbn', '11/10/2027 10:00', '11/10/2027 12:00', 3, 756, 11)
INSERT Viajes Values('Juana sa', 'poiuyt', '11/10/2027 11:00', '11/10/2027 13:00', 49, 562, 34)


Go
-----------------------------------------------------------------------------------------------------------------------------------------------------------------
CREATE PROCEDURE EliminarTerminal
@codigo char(6)
AS
BEGIN
	if not exists (select * from Terminales where Codigo = @codigo)
		return -1
	if exists (select * from Viajes where CodTerminal = @codigo)
		return -2
	
	begin tran
	delete from TerminalesInternacionales where CodTermint = @codigo
	if(@@ERROR != 0)
	begin
		rollback tran
		return -3
	end
	delete from TerminalesNacionales where CodTermnac = @codigo
	if(@@ERROR != 0)
	begin
		rollback tran
		return -3
	end
	delete from Terminales where Codigo = @codigo
	if(@@ERROR != 0)
	begin
		rollback tran
		return -3
	end
	commit tran

	return 1
END
GO

CREATE PROC ModificarViaje
@codigo int,
@NomCompania varchar(20),
@codTerminal char(6),
@Fechasalida datetime,
@fechallegada datetime,
@cantpasa tinyint,
@precio decimal(10,3),
@anden tinyint
as
begin
	declare @variable datetime

	select @variable = FechHorSalida from Viajes where idViaje = @codigo
	
	if (@variable is null)
		return -1
	if (@variable < getdate()) 
		return -2 
	else if not exists ( select Nombre from Compañias where Nombre = @NomCompania)
		return -3
	else if not exists (select codigo from Terminales where Codigo= @codTerminal)
		return -4

	update 
		Viajes 
	set 
		NomCompania =@NomCompania,
		CodTerminal= @codTerminal,
		FechHorSalida = @Fechasalida,
		FechHorLlegada = @fechallegada,
		CantPasajeros = @cantpasa,
		Precio = @precio,
		Anden = @anden
	where
		IdViaje = @codigo
	
	if (@@error != 0)
		return -5

	return 1
END
GO

CREATE PROC AgregarViaje
@NomCompania VARCHAR(30),
@CodTerminal CHAR(6),
@FechHorSalida DATETIME,
@FechHorLlegada DATETIME,
@CantPasajeros TINYINT,
@Precio DECIMAL(10,3),
@Anden TINYINT
AS
BEGIN
	if not exists (select * from Compañias where Nombre = @NomCompania)
	return -1
	if not exists (select * from Terminales where Codigo = @CodTerminal)
	return -2
	   
	INSERT Viajes VALUES (@NomCompania, @CodTerminal, @FechHorSalida, @FechHorLlegada, @CantPasajeros, @Precio, @Anden)
	if(@@error != 0)
	begin
		return -3
	end
	
	RETURN CAST(SCOPE_IDENTITY() AS INT)
END
GO

CREATE PROC ListadoDeViajes
AS
BEGIN
	SELECT 
		Viajes.idViaje,
		Viajes.CodTerminal CodTerminal,
		TerminalesInternacionales.Pais Pais,
		TerminalesNacionales.Taxi ServicioTaxi,
		Compañias.Nombre NombreCompania,
		Viajes.FechHorSalida,
		Viajes.FechHorLlegada,
		Viajes.CantPasajeros,
		Viajes.Precio,
		Viajes.Anden
	FROM 
		Viajes
		LEFT  JOIN TerminalesInternacionales ON TerminalesInternacionales.CodTermint = Viajes.CodTerminal
		LEFT  JOIN TerminalesNacionales ON TerminalesNacionales.CodTermnac = Viajes.CodTerminal
		INNER JOIN Compañias ON Compañias.Nombre = Viajes.NomCompania 
END
GO

CREATE PROC ListadoTotalDeViajesXComp
AS
BEGIN
	SELECT 
	Compañias.Nombre,
	COUNT(viajes.idViaje) CantViajes
	FROM 
		Compañias
		LEFT JOIN Viajes ON Viajes.NomCompania = Compañias.Nombre
	GROUP BY compañias.Nombre
END
GO

CREATE PROC ListadoViajesInterxComp
AS
BEGIN
	SELECT 
	compañias.Nombre,
	COUNT(viajes.idViaje) CantViajes
	FROM 
		Viajes
		INNER JOIN Compañias ON compañias.Nombre=Viajes.NomCompania
		INNER JOIN TerminalesInternacionales ON TerminalesInternacionales.CodTermint=Viajes.CodTerminal
	GROUP BY Compañias.Nombre
END
GO
-----------------------------------------------------------------------------------------------------------------------------
--MOSTRAR DATOS ANTES DE LAS MODIFICACIONES Y ELIMINACION.
exec ListadodeViajes
exec ListadoTotalDeViajesXComp
exec ListadoViajesInterXComp
-----------------------------------------------------------------------------------------------------------------------------
go

set dateformat dmy
declare @aux int
exec @aux = ModificarViaje 2,'cot', 'paybra','26/10/2027 07:00 ', '27/10/2027 09:00', 4, 105, 2 
if (@aux = -1)
	print 'No existe un viaje con ese id'
else if (@aux = -2)
	print 'El viaje ya se realizo anteriormente'
else if (@aux = -3)
	print 'No existe una compañía con el codigo ingresado'
else if (@aux = -4)
	print 'No existe una terminal con el codigo ingresado'
else if (@aux = -5)
	print 'Ocurrio un error inesperado'
else if (@aux = 1)
	print 'Se modifico el viaje correctamente'
go

declare @aux int
exec @aux = EliminarTerminal 'lkjhgf'
if (@aux = -1)
	print 'No existe una terminal con ese codigo'
else if (@aux = -2)
	print 'Tiene un viaje asociado, no se puede eliminar'
else if (@aux = -3)
	print 'Ocurrio un error inesperado'
else if (@aux = 1)
	print 'Se elimino la terminal correctamente'
go


declare @aux int, @idviaje int
exec @aux = AgregarViaje  'copsa','payriv', '16/10/2027 07:10 ', '23/10/2027 18:00', 24, 489, 17
if (@aux = -1)
	print 'No existe una compañia con ese nombre'
else if (@aux = -2)
	print 'No existe una terminal con ese codigo'
else if (@aux = -3)
	print 'Ocurrio un error inesperado'
else 
	print 'Se agrego Viaje:'+  ltrim(@aux) +' correctamente!'
go 

-----------------------------------------------------------------------------------------------------------------------------------------
--MOSTRAR DATOS DESPUES DE LAS MODIFICACIONES Y ELIMINACION.
exec ListadodeViajes
exec ListadoTotalDeViajesXComp
exec ListadoViajesInterXComp
------------------------------------------------------------------------------------------------------------------------------------------