<%@ page pageEncoding="UTF-8" contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c"   uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt"  %>
<%@ taglib prefix="t"   tagdir="/WEB-INF/tags"  %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!doctype html>
<html lang="${empty lang ? 'vi' : lang}">
<head>
  <meta charset="utf-8">
  <title><fmt:message key="app.title"/></title>
</head>
<body>

<fmt:setLocale value="${empty lang ? 'vi' : lang}"/>
<fmt:setBundle basename="app_i18n.messages"/>

<%@ include file="/WEB-INF/views/_layout.jspf" %>

<div class="container my-4">
  <h4 class="mb-3"><fmt:message key="products.title"/></h4>

  <!-- SEARCH FORM -->
  <form method="get" action="<t:urlWithLang value='/products'/>" class="row g-2 mb-3">
    <input type="hidden" name="action" value="search"/>
    <div class="col-auto">
      <input class="form-control"
             type="text"
             name="q"
             value="${param.q}"
             placeholder="Tìm theo tên / mã / danh mục"/>
    </div>
    <div class="col-auto">
      <button class="btn btn-primary">
        <fmt:message key="btn.search"/>
      </button>
    </div>
    <div class="col-auto">
      <c:if test="${not empty param.q}">
        <a class="btn btn-outline-secondary"
           href="<t:urlWithLang value='/products?action=list'/>">
          <fmt:message key="btn.clear"/>
        </a>
      </c:if>
    </div>
  </form>

  <!-- Summary kết quả -->
  <c:if test="${not empty param.q}">
    <p class="text-muted mb-3">
      <fmt:message key="search.resultFor"/>:
      "<b><c:out value='${param.q}'/></b>"
      — <b>${fn:length(products)}</b>
      <fmt:message key="search.items"/>
    </p>
  </c:if>


  <c:choose>
    <c:when test="${empty products}">
      <div class="alert alert-info"><fmt:message key="products.empty"/></div>
    </c:when>
    <c:otherwise>
      <table class="table table-hover bg-white rounded-4">
        <thead>
          <tr>
            <th><fmt:message key="col.id"/></th>
            <th><fmt:message key="col.name"/></th>
            <th><fmt:message key="col.price"/></th>
            <th><fmt:message key="col.weight"/></th>
            <th><fmt:message key="col.category"/></th>
            <th><fmt:message key="col.description"/></th>
            <th></th>
          </tr>
        </thead>
        <tbody>
        <c:forEach var="p" items="${products}">
          <tr>
            <td>${p.id}</td>
            <td>${p.name}</td>
            <td>${p.price}</td>
            <td>${p.weight}</td>
            <td>${p.category}</td>
            <td><c:out value="${p.description}"/></td>
            <td>
              <a class="btn btn-sm btn-outline-primary"
                 href="<t:urlWithLang value='/products/detail?id=${p.id}'/>">
                <fmt:message key="btn.details"/>
              </a>
              <!-- Nút Sửa -->
                <a class="btn btn-sm btn-outline-secondary"
                   href="<t:urlWithLang value='/products/edit?id=${p.id}'/>">
                  <fmt:message key="btn.edit"/>
                </a>

                <!-- Nút Xóa -->
                <form method="post"
                      action="<t:urlWithLang value='/products/delete'/>"
                      style="display:inline"
                      onsubmit="return confirm('Bạn có chắc muốn xóa sản phẩm #${p.id}?');">
                      <input type="hidden" name="id" value="${p.id}"/>
                      <button class="btn btn-sm btn-outline-danger">
                      <fmt:message key="btn.delete"/>  </button>
                </form>
            </td>
          </tr>
        </c:forEach>
        </tbody>
      </table>
    </c:otherwise>
  </c:choose>
</div>
</body>
</html>
