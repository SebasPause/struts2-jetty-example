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

       <s:form theme="simple" id="itemFind" name="itemFind" action="findAlumno" method="post" validate="true">
         <h1><s:text name="form.inicio.message"/></h1>
         <table>
         <tr>
             <td class="evenRow">
               <s:text name="form.dni.message"/>
               <s:textfield id="DNI" name="alumnoBean.DNI"/>
               <s:fielderror fieldName="dni"/>
             </td>
           </tr>
         <tr>
           <td class="evenRow">
               <s:submit align="left" value="Buscar"/>
               <input type="button" value="Nuevo"
                      onclick="window.location.href='goRegistryForm.action'" />
           </td>
         </tr>
         </table>
       </s:form>

</body>
</html>
