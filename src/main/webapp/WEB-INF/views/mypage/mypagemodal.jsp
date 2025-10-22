<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<meta charset="utf-8" />
<meta name="description" content="Chat application interface" />
<title>User Help Page modal</title>
<link rel="stylesheet" href="resources/maincss/globals.css" />
<link rel="stylesheet" href="resources/maincss/style.css" />

<style>
.cusTable {
	margin: 0 auto;
	margin-top: 30px;
	border-collapse: collapse;
	width: 100%;
	text-align: center;
	font-family: "Poppins", Helvetica;
	font-weight: 500;
	color: black;
	font-size: 20px;
}

thead {
	color: #babcc4;
}

.box .text-wrapper-300 {
	margin-left: 20px;
	margin-top: 25px;
	margin-bottom: 45px;
	width: 259.08px;
	height: 43.89px;
	font-family: "Poppins", Helvetica;
	font-weight: 600;
	color: #000000;
	font-size: 22px;
	letter-spacing: -0.22px;
	line-height: normal;
}

.box .text-wrapper-301 {
	margin-left: 20px;
	margin-top: 10px;
	width: 259.08px;
	height: 43.89px;
	font-family: "Poppins", Helvetica;
	font-weight: 600;
	color: #16c098;
	font-size: 15px;
	letter-spacing: -0.22px;
	line-height: normal;
}

body {
	font-family: "Poppins", Helvetica;
	font-weight: 600;
	color: #000000;
	margin: 0;
	display: flex;
}

.right {
	font-size: 23px;
}

.search-sort {
	display: flex;
	gap: 15px;
	margin-left: 70%;
}

.search-sort input, .search-sort select {
	padding: 8px;
	border: 1px solid #ccc;
	border-radius: 8px;
}

table {
	width: 100%;
	border-collapse: collapse;
	margin-top: 20px;
	font-size: 15px;
	font-weight: 100;
}

th, td {
	padding: 25px;
	text-align: left;
	border-bottom: 1px solid #eee;
}

.th-title {
	width: 500px;
}

.th-content {
	width: 700px;
}

.status-active {
	color: #008767;
	border: 1px solid #008767;
	background-color: #a6e7d8;
	padding: 6px 12px;
	font-size: 14px;
}

.status-inactive {
	color: #df0404;
	border: 1px solid #df0404;
	padding: 6px 12px;
	font-size: 14px;
	background-color: #ffc5c5;
}

.pagination {
	height: 50px; /* 버튼 높이에 맞게 */
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-top: 130px;
	margin-left: 0px;
	margin-right: 275px;
	position: relative; /* 자식 요소 정렬 기준 */
}

.pagination-left {
	position: absolute;
	left: 50%;
	transform: translateX(-50%); /* 진짜 가운데로 이동 */
	display: flex;
	gap: 8px;
}

.pagination-right {
	position: absolute;
	display: flex;
	right: -100px;
	top: 50%;
	transform: translateY(-50%);
}

.pagination-right .new-button {
	width: 85.19px;
	height: 34px;
	color: #9197b3;
	border: 1px solid #b1effd;
	background-color: #b1effd61;
	padding: 6px 12px;
	font-size: 14px;
}

.pagination-left button, .pagination-right button {
	padding: 8px 12px;
	margin: 0 4px;
	border: 1px solid #ccc;
	background: white;
	cursor: pointer;
	font-size: 14px;
}

.pagination-left button.active {
	background: #38bdf8;
	color: white;
}

.new-button {
	background-color: #38bdf8;
	color: black;
	border: 1px solid #38bdf8;
	font-weight: bold;
	border-radius: 4px;
}

.new-button:hover {
	background-color: #0ea5e9;
}

.footer {
	margin-top: 18px;
	margin-left: 50px;
	color: #b5b7c0;
	font-size: 14px;
}
</style>

</head>
<body>
	<div class="box">
		<button type="button" class="open-sidebar-button"
			aria-label="Open sidebar">
			<img src="https://c.animaapp.com/mgoqf50tgKocfE/img/layout-right.svg"
				alt="" aria-hidden="true" />
		</button>
		<div class="group">
			<div class="div">
				<div class="rectangle"></div>
				<nav class="list-menu" aria-label="Primary navigation">
					<button type="button" class="list-menu-button"
						onclick="location.href='goMypage'">
						<img class="message-question"
							src="https://c.animaapp.com/mgoqf50tgKocfE/img/message-question-1.svg"
							alt="" aria-hidden="true" /> <span class="text-wrapper">Dashboard</span>
					</button>
				</nav>
				<nav class="list-menu-2" aria-label="Secondary navigation">
					<button type="button" class="list-menu-button-2"
						onclick="location.href='goMypageHelp'">
						<img class="element-square"
							src="https://c.animaapp.com/mgoqf50tgKocfE/img/message-question-1-1.svg"
							alt="" aria-hidden="true" /> <span class="text-wrapper-2">Help</span>
					</button>
				</nav>
				<div class="profile-divider" aria-hidden="true"></div>
				<div class="ellipse" aria-hidden="true"></div>
				<div class="group-2">
					<div class="text-wrapper-4">User</div>
					<div class="text-wrapper-5">General member</div>
				</div>
				<button type="button" class="chevron-down-button"
					aria-label="Expand user menu">
					<img class="chevron-down"
						src="https://c.animaapp.com/mgoqf50tgKocfE/img/chevron-down-2.svg"
						alt="" aria-hidden="true" />
				</button>
				<header class="group-3">
					<img class="setting"
						src="https://c.animaapp.com/mgoqf50tgKocfE/img/setting-1.svg"
						alt="" aria-hidden="true" />
					<h1 class="text-wrapper-6">
						<a href="/goMypage">User</a>
					</h1>
				</header>
				<button type="button" class="layout-right-button"
					aria-label="Toggle layout">
					<img class="layout-right"
						src="https://c.animaapp.com/mgoqf50tgKocfE/img/layout-right.svg"
						alt="" aria-hidden="true" />
				</button>
				<div class="vector" aria-hidden="true"></div>
			</div>
			<!-- Main Content -->
			<div class="main-content">

				<div class="text-wrapper-300">Help</div>
				<table>
					<thead>
						<tr>
							<th class="th-title">Title</th>
							<th class="th-content" colspan="4">Content</th>
							<th>Status</th>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td>DoYoung is pig?</td>
							<td colspan="4">Microsoft</td>
							<td><span class="status-active">&nbsp;&nbsp;Active&nbsp;&nbsp;</span></td>
						</tr>
						<tr>
							<td>Floyd Miles</td>
							<td colspan="4">Yahoo</td>
							<td><span class="status-inactive">&nbsp;Inactive</span></td>
						</tr>
						<tr>
							<td>Ronald Richards</td>
							<td colspan="4">Adobe</td>
							<td><span class="status-inactive">&nbsp;Inactive</span></td>
						</tr>
						<tr>
							<td>Marvin McKinney</td>
							<td colspan="4">Tesla</td>
							<td><span class="status-active">&nbsp;&nbsp;Active&nbsp;&nbsp;</span></td>
						</tr>
						<tr>
							<td>Jerome Bell</td>
							<td colspan="4">Google</td>
							<td><span class="status-active">&nbsp;&nbsp;Active&nbsp;&nbsp;</span></td>
						</tr>
						<tr>
							<td>Kathryn Murphy</td>
							<td colspan="4">Microsoft</td>
							<td><span class="status-active">&nbsp;&nbsp;Active&nbsp;&nbsp;</span></td>
						</tr>
						<tr>
							<td>Jacob Jones</td>
							<td colspan="4">Yahoo</td>
							<td><span class="status-active">&nbsp;&nbsp;Active&nbsp;&nbsp;</span></td>
						</tr>
						<tr>
							<td>Kristin Watson</td>
							<td colspan="4">Facebook</td>
							<td><span class="status-inactive">&nbsp;Inactive</span></td>
						</tr>
					</tbody>
				</table>

				<div class="pagination">
					<div class="pagination-left">
						<button>&lt;</button>
						<button class="active">1</button>
						<button>2</button>
						<button>3</button>
						<button>4</button>
						<button>...</button>
						<button>40</button>
						<button>&gt;</button>
					</div>
					<div class="pagination-right">
						<button class="new-button">New</button>
					</div>
				</div>

				<div class="footer">Showing data 1 to 8 of 256K entries</div>
			</div>
			<aside class="right">
				<div>Hello User👋</div>


				<button type="button" class="notifications"
					aria-label="Notifications">
					<span class="badge" aria-label="1 new notification"></span>
				</button>
				<div class="calender">
					<img class="icon"
						src="https://c.animaapp.com/mgoqf50tgKocfE/img/icon-1.svg" alt=""
						aria-hidden="true" />
					<time class="text-wrapper-8" datetime="2022-05-19">19 May
						2022</time>
				</div>
				<button type="button" class="profile-button"
					aria-label="User profile">
					<img class="profile"
						src="https://c.animaapp.com/mgoqf50tgKocfE/img/profile.png"
						alt="User profile" />
				</button>
			</aside>
			<div class="ellipse-2" aria-hidden="true"></div>
			<img class="vector-3"
				src="https://c.animaapp.com/mgoqf50tgKocfE/img/vector-2.svg" alt=""
				role="presentation" /> <img class="group-4"
				src="https://c.animaapp.com/mgoqf50tgKocfE/img/group.png" alt=""
				role="presentation" />

			<!-- New 모달 -->
			<div id="modal" role="dialog" aria-modal="true"
				aria-labelledby="modalTitle" aria-hidden="true"
				style="position: fixed; inset: 0; display: none; z-index: 1000">
				<div class="backdrop" data-close
					style="position: absolute; inset: 0; background: rgba(17, 24, 39, .35)"></div>
				<div class="panel" role="document"
					style="position: absolute; left: 50%; top: 52%; transform: translate(-50%, -50%); width: min(640px, 94vw); background: #fff; border-radius: 20px; border: 1px solid #eef0f4; box-shadow: 0 12px 40px rgba(16, 24, 40, .09)">
					<header
						style="display: flex; align-items: center; gap: 10px; padding: 20px 24px">
						<div aria-hidden="true"
							style="width: 28px; height: 28px; border-radius: 999px; background: radial-gradient(circle at 30% 30%, #ffd29f, #ff7dd9 55%, #7cc2ff 100%)"></div>
						<h3 id="modalTitle"
							style="margin: 0; font-size: 16px; font-weight: 700">Help
							Editor</h3>
					</header>
					<div style="padding: 0 24px 24px">
						<div style="font-size: 12px; color: #848d99; margin: 10px 0 6px">Title</div>
						<input id="mTitle" type="text"
							style="width: 100%; border: 1px solid #e7e9ee; background: #f4f6f8; border-radius: 12px; padding: 12px 14px; outline: none; font-size: 14px">
						<div style="font-size: 12px; color: #848d99; margin: 10px 0 6px">Content</div>
						<textarea id="mContent"
							style="width: 100%; height: 160px; border: 1px solid #e7e9ee; background: #f4f6f8; border-radius: 12px; padding: 12px 14px; outline: none; font-size: 14px; resize: vertical"></textarea>
						<div style="font-size: 12px; color: #848d99; margin: 10px 0 6px">Re-Content</div>
						<textarea id="mRe"
							style="width: 100%; height: 140px; border: 1px solid #e7e9ee; background: #f4f6f8; border-radius: 12px; padding: 12px 14px; outline: none; font-size: 14px; resize: vertical"></textarea>
					</div>
					<div style="display: flex; padding: 18px 24px 24px">
						<button id="btnSend" type="button"
							style="flex: 1; border: 0; border-radius: 12px; padding: 12px 14px; font-weight: 800; cursor: pointer; background: #c7effd; color: #0f172a">
							Send</button>
					</div>
				</div>
			</div>


		</div>
	</div>
	<script>
(function(){
  // ===== 사이드바 토글 =====
  const sidebar = document.querySelector('.box .div');
  const toggleButton = document.querySelector('.layout-right-button');
  const openButton = document.querySelector('.open-sidebar-button');
  const mainContent = document.querySelector('.main-content');
  const bottomBar = document.querySelector('.bottom-bar');
  const paginationRight = document.querySelector('.pagination-right');
  let isSidebarOpen = true;

  if (toggleButton && sidebar){
    toggleButton.addEventListener('click', () => {
      if (isSidebarOpen) {
        sidebar.style.transform = 'translateX(-260px)';
        openButton && openButton.classList.add('visible');
        if (mainContent) mainContent.style.left = '0';
        if (bottomBar) bottomBar.style.left = '0';
        if (paginationRight) paginationRight.style.right = 'calc(-100px + 260px)';
      } else {
        sidebar.style.transform = 'translateX(0)';
        openButton && openButton.classList.remove('visible');
        if (mainContent) mainContent.style.left = '260px';
        if (bottomBar) bottomBar.style.left = '260px';
        if (paginationRight) paginationRight.style.right = '-100px';
      }
      isSidebarOpen = !isSidebarOpen;
    });

    openButton && openButton.addEventListener('click', () => {
      sidebar.style.transform = 'translateX(0)';
      openButton.classList.remove('visible');
      if (mainContent) mainContent.style.left = '260px';
      if (bottomBar) bottomBar.style.left = '260px';
      if (paginationRight) paginationRight.style.right = '-100px';
      isSidebarOpen = true;
    });
  }

  // ===== 모달 =====
  const modal = document.getElementById('modal');
  const panel = modal?.querySelector('.panel');
  const backdrop = modal?.querySelector('.backdrop');
  const btnNew = document.querySelector('.pagination-right .new-button');
  const btnSend = document.getElementById('btnSend');
  const mTitle = document.getElementById('mTitle');
  const mContent = document.getElementById('mContent');
  const mRe = document.getElementById('mRe');
  const tbody = document.querySelector('table tbody');

  let lastTrigger = null; // 포커스 복귀용
  let editRow = null;     // 편집중 tr

  function lockScroll(){ document.documentElement.style.overflow = document.body.style.overflow = 'hidden'; }
  function unlockScroll(){ document.documentElement.style.overflow = document.body.style.overflow = ''; }

  function openModal(prefill, row){
    editRow = row ?? null;
    if (mTitle)   mTitle.value   = prefill?.title   || '';
    if (mContent) mContent.value = prefill?.content || '';
    if (mRe)      mRe.value      = '';
    modal.style.display = 'block';
    modal.setAttribute('aria-hidden', 'false');
    lockScroll();
    requestAnimationFrame(()=> mTitle && mTitle.focus());
  }
  function closeModal(){
    modal.style.display = 'none';
    modal.setAttribute('aria-hidden', 'true');
    unlockScroll();
    editRow = null;
    if (lastTrigger && typeof lastTrigger.focus === 'function') lastTrigger.focus();
  }

  // 배경 클릭 닫기
  backdrop && backdrop.addEventListener('click', closeModal);
  // 패널 클릭 전파 차단
  panel && panel.addEventListener('click', e => e.stopPropagation());

  // 포커스 트랩 + 단축키
  modal && modal.addEventListener('keydown', (e)=>{
    if (modal.getAttribute('aria-hidden') === 'true') return;

    if (e.key === 'Escape'){ e.preventDefault(); closeModal(); return; }
    if ((e.ctrlKey || e.metaKey) && e.key === 'Enter'){ e.preventDefault(); btnSend && btnSend.click(); return; }

    if (e.key === 'Tab'){
      const focusables = Array.from(panel.querySelectorAll(
        'a[href], button:not([disabled]), textarea, input, select, [tabindex]:not([tabindex="-1"])'
      ));
      if (!focusables.length) return;
      const first = focusables[0], last = focusables[focusables.length-1];
      if (e.shiftKey && document.activeElement === first){ e.preventDefault(); last.focus(); }
      else if (!e.shiftKey && document.activeElement === last){ e.preventDefault(); first.focus(); }
    }
  });

  // New → 빈 모달
  btnNew && btnNew.addEventListener('click', ()=>{
    lastTrigger = btnNew;
    openModal(null, null);
  });

  // 표: 상태 토글 + 행 클릭/Enter로 편집
  if (tbody){
    tbody.addEventListener('click', (e)=>{
      // 상태 칩(span) 토글
      const status = e.target.closest('.status-active, .status-inactive');
      if (status){
        const active = status.classList.contains('status-active');
        if (active){
          status.classList.remove('status-active');
          status.classList.add('status-inactive');
          status.textContent = ' Inactive';
        }else{
          status.classList.remove('status-inactive');
          status.classList.add('status-active');
          status.textContent = '  Active  ';
        }
        return;
      }
      // 행 클릭 → 모달 프리필
      const tr = e.target.closest('tr');
      if (!tr) return;
      const cells = tr.children; // [0]=Title, [1]=Content(colspan=4), [2]=Status
      lastTrigger = tr;
      openModal({
        title: (cells[0]?.textContent || '').trim(),
        content: (cells[1]?.textContent || '').trim()
      }, tr);
    });

    tbody.addEventListener('keydown', (e)=>{
      if (e.key !== 'Enter') return;
      const tr = e.target.closest('tr');
      if (!tr) return;
      const cells = tr.children;
      lastTrigger = tr;
      openModal({
        title: (cells[0]?.textContent || '').trim(),
        content: (cells[1]?.textContent || '').trim()
      }, tr);
    });
  }

  // Send → 검증 후 반영(편집/신규) + 닫기
  btnSend && btnSend.addEventListener('click', ()=>{
    const title = (mTitle?.value || '').trim();
    const content = (mContent?.value || '').trim();
    if (!title){ mTitle && mTitle.focus(); return; }
    if (!content){ mContent && mContent.focus(); return; }

    if (editRow && tbody.contains(editRow)){
      const cells = editRow.children; // [0]=Title, [1]=Content
      if (cells[0]) cells[0].textContent = title;
      if (cells[1]) cells[1].textContent = content;
    } else if (tbody){
      const tr = document.createElement('tr');
      tr.innerHTML = `
        <td>${title}</td>
        <td colspan="4">${content}</td>
        <td><span class="status-active">&nbsp;&nbsp;Active&nbsp;&nbsp;</span></td>
      `;
      tbody.prepend(tr);
    }
    closeModal();
  });

  // 전역 ESC로 닫기
  document.addEventListener('keydown', (e)=>{
    if (e.key === 'Escape' && modal && modal.getAttribute('aria-hidden') === 'false') closeModal();
  });
})();
</script>

</body>
</html>