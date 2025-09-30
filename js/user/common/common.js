

/* #MODAL(POPUP) COMMON */

// 공통 모달 열 시 
function openModalBase() {
    document.querySelector('html').classList.add('seal');
    document.querySelector('body').classList.add('seal');
	// pauseAllYoutube();
}
// //공통 모달 열 시 

// 공통 모달 닫을 시 
function closeModalBase() {
    document.querySelector('html').classList.remove('seal');
    document.querySelector('body').classList.remove('seal');
	// pauseAllYoutube();
}
// //공통 모달 닫을 시 

/* END MODAL(POPUP) COMMON */

document.addEventListener('DOMContentLoaded', () => {

    const btnsModalClose = document.querySelectorAll('.modal-wrap .btn-wrap:has(.btn-close)')
    const btnsModalClose2 = document.querySelectorAll('.modal-wrap .btn-close')
    const modalMenuWrap = document.querySelector('.modal-menu-wrap');

    
    /* #MODAL(POPUP) COMMON CLOSE */
    btnsModalClose.forEach( btn =>  {
        btn.addEventListener('click', () => {
            closeModalBase();
            btn.closest('.modal-wrap').classList.remove('active');
        })
    })
    btnsModalClose2.forEach( btn =>  {
        btn.addEventListener('click', () => {
            closeModalBase();
            btn.closest('.modal-wrap').classList.remove('active');
        })
    })
    /* END MODAL(POPUP) COMMON CLOSE */



    /* #FULLMENU */
    const headerLayout = document.querySelector('header .layout');
    headerLayout.querySelector('.btn-fullmenu').addEventListener('click', () => {
        openModalBase();
        modalMenuWrap.classList.add('active');
    })
    /* END FULLMENU */
    
})

