<c:if test="${totalPages > 0}">
    <div class="pagination">
        <span class="total">共 ${total} 条，第 ${page} / ${totalPages} 页</span>
        <a class="${page <= 1 ? 'disabled' : ''}" href="?page=${page - 1}${baseQuery}">上一页</a>
        <c:forEach begin="1" end="${totalPages}" var="i">
            <c:choose>
                <c:when test="${i == page}"><span class="current">${i}</span></c:when>
                <c:otherwise><a href="?page=${i}${baseQuery}">${i}</a></c:otherwise>
            </c:choose>
        </c:forEach>
        <a class="${page >= totalPages ? 'disabled' : ''}" href="?page=${page + 1}${baseQuery}">下一页</a>
    </div>
</c:if>
