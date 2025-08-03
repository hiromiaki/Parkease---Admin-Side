const allSideMenu = document.querySelectorAll('#sidebar .side-menu.top li a');

allSideMenu.forEach(item => {
	const li = item.parentElement;

	item.addEventListener('click', function () {
		allSideMenu.forEach(i => {
			i.parentElement.classList.remove('active');
		});
		li.classList.add('active');
	});
});

// TOGGLE SIDEBAR
const menuBar = document.querySelector('#content nav .bx.bx-menu');
const sidebar = document.getElementById('sidebar');

// Load sidebar state from localStorage
if (localStorage.getItem('sidebarState') === 'hide') {
	sidebar.classList.add('hide');
} else {
	sidebar.classList.remove('hide');
}

menuBar.addEventListener('click', function () {
	sidebar.classList.toggle('hide');
	// Save sidebar state to localStorage
	if (sidebar.classList.contains('hide')) {
		localStorage.setItem('sidebarState', 'hide');
	} else {
		localStorage.removeItem('sidebarState');
	}
});

const searchButton = document.querySelector('#content nav form .form-input button');
const searchButtonIcon = document.querySelector('#content nav form .form-input button .bx');
const searchForm = document.querySelector('#content nav form');

searchButton.addEventListener('click', function (e) {
	if (window.innerWidth < 576) {
		e.preventDefault();
		searchForm.classList.toggle('show');
		if (searchForm.classList.contains('show')) {
			searchButtonIcon.classList.replace('bx-search', 'bx-x');
		} else {
			searchButtonIcon.classList.replace('bx-x', 'bx-search');
		}
	}
});

if (window.innerWidth < 768) {
	sidebar.classList.add('hide');
} else if (window.innerWidth > 576) {
	searchButtonIcon.classList.replace('bx-x', 'bx-search');
	searchForm.classList.remove('show');
}

window.addEventListener('resize', function () {
	if (this.innerWidth > 576) {
		searchButtonIcon.classList.replace('bx-x', 'bx-search');
		searchForm.classList.remove('show');
	}
});

const switchMode = document.getElementById('switch-mode');

switchMode.addEventListener('change', function () {
	if (this.checked) {
		document.body.classList.add('dark');
		localStorage.setItem('theme', 'dark');
	} else {
		document.body.classList.remove('dark');
		localStorage.removeItem('theme');
	}
});

// Load theme from localStorage
if (localStorage.getItem('theme') === 'dark') {
	switchMode.checked = true;
	document.body.classList.add('dark');
} else {
	switchMode.checked = false;
	document.body.classList.remove('dark');
}
