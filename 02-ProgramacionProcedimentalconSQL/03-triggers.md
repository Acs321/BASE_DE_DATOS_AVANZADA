# Triggers (Disparadores)

## ¿Que es un trigger?
es un bloque de codigo que se ejecuta automaticamente cuando ocurre un evento en una tabla

🍕Eventos
- INSERT
- UPDATE
- DELETE

💀 No se ejecutan manualmente, se activan solos.
## ☠️ ¿Para que sirven?

- Validacione
- Auditoria
- Reglas de negocio
- Automaticacion 

## 📌TIPOS DE TRIGGERS 
- AFTER TRIGGER 
Se ejecutan despues de un evento

- INSERT OF
Remplaza la operacion original

 ## 👺 Sintaxis basica 

 ```sql
CREATE TRIGGER nombre_trigger
ON nombre_tabla
AFTER INSERT
AS 
    BEGIN
        ---Codigo
    END

 ```

 ## Tablas especiales 

| Tabla             | Contenido           |
| :-----------------| :-------------------|
| INSERTED          | Nuevos datos        |
| DELETED           | Datos Anteriores    |
