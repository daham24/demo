<%-- views/author/edit.jsp --%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Edit Author — LibraryMS</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen">

<jsp:include page="/views/shared/navbar.jsp"/>

<div class="max-w-2xl mx-auto px-6 py-10">

  <div class="flex items-center gap-2 text-sm text-gray-500 mb-6">
    <a href="${pageContext.request.contextPath}/authors/list" class="hover:text-gray-900 transition-colors">Authors</a>
    <span>/</span>
    <span class="text-gray-900 font-medium">Edit Author</span>
  </div>

  <div class="bg-white rounded-2xl border border-gray-100 p-8">
    <h1 class="text-xl font-semibold text-gray-900 mb-1">Edit Author</h1>
    <p class="text-sm text-gray-500 mb-8">Update details for <strong>${author.name}</strong>.</p>

    <form action="${pageContext.request.contextPath}/authors/edit" method="post">
      <input type="hidden" name="authorId" value="${author.authorId}"/>
      <input type="hidden" name="type"     value="${author.type}"/>

      <%-- Type badge (read-only on edit) --%>
      <div class="mb-6">
        <label class="block text-sm font-medium text-gray-700 mb-2">Author Type</label>
        <span class="inline-flex items-center px-3 py-1.5 rounded-lg text-sm font-medium
                        ${author.type == 'guest' ? 'bg-amber-50 text-amber-700' : 'bg-indigo-50 text-indigo-700'}">
          ${author.typeLabel}
        </span>
      </div>

      <%-- Common Fields --%>
      <div class="grid grid-cols-2 gap-4 mb-4">
        <div class="col-span-2">
          <label class="block text-sm font-medium text-gray-700 mb-1">Full Name <span class="text-red-500">*</span></label>
          <input type="text" name="name" required value="${author.name}"
                 class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
        </div>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Email <span class="text-red-500">*</span></label>
          <input type="email" name="email" required value="${author.email}"
                 class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
        </div>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Books Written</label>
          <input type="text" name="booksWritten" value="${author.booksWritten}"
                 class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
        </div>
        <div class="col-span-2">
          <label class="block text-sm font-medium text-gray-700 mb-1">Biography</label>
          <textarea name="bio" rows="3"
                    class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 resize-none">${author.bio}</textarea>
        </div>
      </div>

      <%-- Permanent-specific --%>
      <c:if test="${author.type == 'permanent'}">
        <div class="grid grid-cols-2 gap-4 mb-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Department</label>
            <select name="department"
                    class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500 bg-white">
              <c:forEach var="dept" items="${['Literature','Science','Technology','History','Arts']}">
                <option value="${dept}" ${author.department == dept ? 'selected' : ''}>${dept}</option>
              </c:forEach>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Years Active</label>
            <input type="number" name="yearsActive" min="0" value="${author.yearsActive}"
                   class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
          </div>
        </div>
      </c:if>

      <%-- Guest-specific --%>
      <c:if test="${author.type == 'guest'}">
        <div class="grid grid-cols-2 gap-4 mb-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Invited By</label>
            <input type="text" name="invitedBy" value="${author.invitedBy}"
                   class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Contract End Date</label>
            <input type="date" name="contractEnd" value="${author.contractEnd}"
                   class="w-full px-4 py-2.5 rounded-lg border border-gray-200 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500"/>
          </div>
        </div>
      </c:if>

      <div class="flex items-center gap-3 pt-4 border-t border-gray-100 mt-6">
        <button type="submit"
                class="px-6 py-2.5 bg-indigo-600 text-white rounded-lg text-sm font-medium hover:bg-indigo-700 transition-colors">
          Save Changes
        </button>
        <a href="${pageContext.request.contextPath}/authors/list"
           class="px-6 py-2.5 border border-gray-200 text-gray-600 rounded-lg text-sm font-medium hover:bg-gray-50 transition-colors">
          Cancel
        </a>
      </div>
    </form>
  </div>
</div>
</body>
</html>
