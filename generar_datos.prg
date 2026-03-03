SET DATE TO DMY
SET CENTURY ON

* Inicializar aleatorio
RAND(-1)

*-----------------------------------------
* CONFIGURACIÓN
*-----------------------------------------
lcFichero = "ventas.txt"
IF FILE(lcFichero)
    DELETE FILE (lcFichero)
ENDIF

hFile = FCREATE(lcFichero)

* Semana 1: lunes 23/02/2026
ldSemana1 = CTOD("23/02/2026")

* Empresas
DIMENSION aEmpresas[5]
aEmpresas[1] = "empresa_01"
aEmpresas[2] = "empresa_02"
aEmpresas[3] = "empresa_03"
aEmpresas[4] = "empresa_04"
aEmpresas[5] = "empresa_05"

* Productos fijos
DIMENSION aProd[5,5]
aProd[1,1] = "8412345678901"
aProd[1,2] = "Samsung"
aProd[1,3] = "Galaxy A14"
aProd[1,4] = "Smartphones"
aProd[1,5] = 189.90

aProd[2,1] = "8423456789012"
aProd[2,2] = "LG"
aProd[2,3] = "UltraWash 8kg"
aProd[2,4] = "Lavadoras"
aProd[2,5] = 329.00

aProd[3,1] = "8434567890123"
aProd[3,2] = "Sony"
aProd[3,3] = "WH-CH520"
aProd[3,4] = "Auriculares"
aProd[3,5] = 49.99

aProd[4,1] = "8445678901234"
aProd[4,2] = "HP"
aProd[4,3] = "DeskJet 2720e"
aProd[4,4] = "Impresoras"
aProd[4,5] = 59.90

aProd[5,1] = "8456789012345"
aProd[5,2] = "Xiaomi"
aProd[5,3] = "Redmi Note 13"
aProd[5,4] = "Smartphones"
aProd[5,5] = 219.00

*-----------------------------------------
* GENERAR 52 SEMANAS
*-----------------------------------------
FOR nSemana = 1 TO 52

    * Lunes de la semana actual
    ldLunes = ldSemana1 - ((nSemana - 1) * 7)

    * Fechas lunes a viernes
    DIMENSION aFechas[5]
    FOR d = 1 TO 5
        aFechas[d] = ldLunes + (d - 1)
    ENDFOR

    * Mezclar empresas dentro de la semana
	DIMENSION aMix[5]
	FOR i = 1 TO 5
	    aMix[i] = aEmpresas[i]
	ENDFOR

	FOR i = 1 TO 5
	    nSwap = INT(RAND() * 5) + 1
	    lcTmp = aMix[i]
	    aMix[i] = aMix[nSwap]
	    aMix[nSwap] = lcTmp
	ENDFOR

    * Generar 5 líneas por empresa
    FOR e = 1 TO 5
        lcEmpresa = aMix[e]

        FOR p = 1 TO 5
            lcFecha = DTOC(aFechas[p])
            lcFecha = STRTRAN(lcFecha, "/", "-")

            lcEAN     = aProd[p,1]
            lcMarca   = aProd[p,2]
            lcModelo  = aProd[p,3]
            lcFamilia = aProd[p,4]
            lnPrecio  = aProd[p,5]

            lnVentas = INT(RAND() * 15) + 1

            lcLinea = ;
                lcFecha + " | " + ;
                lcEmpresa + " | " + ;
                lcEAN + " | " + ;
                lcMarca + " | " + ;
                lcModelo + " | " + ;
                lcFamilia + " | " + ;
                TRANSFORM(lnVentas) + " | " + ;
                TRANSFORM(lnPrecio)

            =FPUTS(hFile, lcLinea)
        ENDFOR
    ENDFOR

ENDFOR

FCLOSE(hFile)

MESSAGEBOX("Fichero generado: " + lcFichero)