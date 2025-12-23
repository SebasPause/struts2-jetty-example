<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="s" uri="/struts-tags" %>
<%@ taglib prefix="sx" uri="/struts-dojo-tags" %>
<!DOCTYPE html>
<html>
<head>
  <title><s:text name="hello.message"/></title>
  <s:head/>
  <sx:head/>
</head>

<body>

    <h1>Alumno: </h1>
    <table>
        <tr>
            <td class="evenRow">
                <s:text name="form.dni.message"/>
                <s:textfield id="DNI" name="alumnoBean.DNI" readonly="true" theme="simple"/>
            </td>
        </tr>
        <tr>
                <td class="evenRow">
                  <s:text name="form.nombre.message"/>
                  <s:textfield id="nombre" name="alumnoBean.nombre" readonly="true" theme="simple"/>
                </td>
          </tr>
          <tr>
                <td class="evenRow">
                  <s:text name="form.apellido1.message"/>
                  <s:textfield id="apellido1" name="alumnoBean.apellido1" readonly="true" theme="simple"/>
                </td>
          </tr>
          <tr>
                <td class="evenRow">
                  <s:text name="form.apellido2.message"/>
                  <s:textfield id="apellido2" name="alumnoBean.apellido2" readonly="true" theme="simple"/>
                </td>
          </tr>
          <tr>
                <td class="evenRow">
                  <s:text name="form.email.message"/>
                  <s:textfield id="email" name="alumnoBean.email" readonly="true" theme="simple"/>
                </td>
          </tr>
          <tr>
                <td class="evenRow">
                  <s:text name="form.telefono.message"/>
                  <s:textfield  id="telefono" name="alumnoBean.telefono" type="number" min="0" readonly="true" theme="simple"/>
                </td>
          </tr>
        <tr>
            <td class="evenRow">
                <s:text name="form.direccion.message"/>
                <s:textfield id="direccion" name="alumnoBean.direccion" readonly="true" theme="simple"/>
            </td>
        </tr>
        <tr>
            <td class="evenRow">
                <s:text name="form.edad.message"/>
                <s:textfield  id="edad" name="alumnoBean.edad" type="number" min="0" readonly="true" theme="simple"/>
            </td>
        </tr>
        <tr>
            <td class="evenRow">
                <s:text name="form.fechaNacimiento.message"/>
                <sx:datetimepicker id="fechaNacimiento" name="alumnoBean.fechaNacimiento" disabled="true" />
            </td>
        </tr>
        <tr>
            <td class="evenRow">
                <s:text name="form.fechaRegistro.message"/>
                <sx:datetimepicker id="fechaRegistro" name="alumnoBean.fechaRegistro" disabled="true" />
            </td>
        </tr>
        <tr>
            <td class="evenRow">
                <input type="button" value="Volver"
                       onclick="window.location.href='inicio.action'" />
            </td>
    </table>
</body>
</html>