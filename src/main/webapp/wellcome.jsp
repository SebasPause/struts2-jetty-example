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

    <h1>Resumen de factura: </h1>
    <table>
        <tr>
            <td class="evenRow">
                <s:text name="form.subject.message"/>
                <s:textfield id="subject" name="invoiceBean.subject" readonly="true" theme="simple"/>
            </td>
        </tr>
        <tr>
            <td class="evenRow">
                <s:text name="form.fromDate.message"/>
                <sx:datetimepicker id="dateFrom" name="invoiceBean.dateFrom" disabled="true"/>
            </td>
        </tr>
        <tr>
            <td class="evenRow">
                <s:text name="form.toDate.message"/>
                <sx:datetimepicker id="dateTo" name="invoiceBean.dateTo" disabled="true" />
            </td>
        </tr>
    </table>
</body>
</html>