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



<s:form theme="simple" id="alumnoAdd" name="alumnoAdd" action="altaAlumno" method="post" validate="true">
  <h1><s:text name="form.tittle.message"/></h1>
  <table>
  <tr>
      <td class="evenRow">
        <s:text name="form.dni.message"/>
        <s:textfield id="dni" name="alumnoBean.DNI"/>
        <s:fielderror fieldName="dni"/>
      </td>
  </tr>
  <tr>
        <td class="evenRow">
          <s:text name="form.nombre.message"/>
          <s:textfield id="nombre" name="alumnoBean.nombre"/>
        </td>
  </tr>
  <tr>
        <td class="evenRow">
          <s:text name="form.apellido1.message"/>
          <s:textfield id="apellido1" name="alumnoBean.apellido1"/>
        </td>
  </tr>
  <tr>
        <td class="evenRow">
          <s:text name="form.apellido2.message"/>
          <s:textfield id="apellido2" name="alumnoBean.apellido2"/>
        </td>
  </tr>
  <tr>
        <td class="evenRow">
          <s:text name="form.email.message"/>
          <s:textfield id="email" name="alumnoBean.email"/>
        </td>
  </tr>
  <tr>
        <td class="evenRow">
          <s:text name="form.telefono.message"/>
          <s:textfield  id="telefono" name="alumnoBean.telefono" type="number" min="0"/>
        </td>
  </tr>
  <tr>
        <td class="evenRow">
          <s:text name="form.direccion.message"/>
          <s:textfield id="direccion" name="alumnoBean.direccion"/>
        </td>
  </tr>
  <tr>
        <td class="evenRow">
          <s:text name="form.edad.message"/>
          <s:textfield  id="edad" name="alumnoBean.edad" type="number" min="0"/>
        </td>
  </tr>
  <tr>
      <td class="evenRow">
        <s:text name="form.fechaNacimiento.message"/>
        <sx:datetimepicker id="dateFrom" name="alumnoBean.fechaNacimiento"/>
      </td>
    </tr>
  <tr>
    <td class="evenRow">
       <s:text name="form.fechaRegistro.message"/>
       <sx:datetimepicker id="dateTo" name="alumnoBean.fechaRegistro" />
    </td>
  </tr>
  <tr>
    <td class="evenRow">
        <s:submit align="left" value="Guardar"/>
        <input type="button" value="Volver"
               onclick="window.location.href='inicio.action'" />
    </td>
  </tr>
  </table>
</s:form>

</body>
</html>
