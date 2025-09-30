

document.addEventListener('DOMContentLoaded', () => {
    const nav = document.querySelector('nav');
    
    let dataMenu = [];
    for(let i = 0; i < 5; i++) {
        dataMenu[i] = [];
    }

    $.ajax({
        type: 'GET',
        url: ctx + '/json/user/nav/nav.json',
        dataType: 'json',
        success: function(data) {
            // console.log("nav 성공");


            data.forEach(item => {
                for(let i = 0; i < 5; i++) {
                    if(item.level == i + 1) {
                        dataMenu[i].push(item);
                    }
                }
                /* logo html 생성 */
                if(item.index == 0) {
                    console.log(item.index);

                    const logos = document.querySelectorAll('a.logo');
                    logos.forEach( logo => {
                        logo.href = basePath + item.path;
                    })
                } 
                /* logo html 생성 */
            });

            nav.innerHTML = `
            <ul class="menu-list" data-level="1">
            </ul>
            `;

            dataMenu.forEach((menus, idx) => {
                menus.forEach(menu => {

                    
                    let ul = menu.nav.group.groupName && menu.level >= 2 
                    ? nav.querySelector(`[data-menu="${menu.nav.group.groupName[idx - 1]}"] .menu-list[data-level="${menu.level}"]`) 
                    : nav.querySelector(`[data-level="${idx + 1}"]`);
    
                    let isCurrent = false;
                    console.log(pagePubbleType);
                    menu.nav.group.groupName.forEach( name => {
                        if(pagePubbleType == name) {
                            isCurrent = true;
                        }
                    })
                    const current = isCurrent ? 'current' : '';

                    let html = `
                    <li class="menu-plate ${current}" data-menu="${menu.pathKey}">
                        <div class="menu-wrap">
                            <a href="${basePath}${menu.path}" class="btn menu">
                                <div class="txt">${menu.title}</div>
                            </a>
                            <ul class="menu-list" data-level="${menu.level + 1}">
                            </ul>
                        </div>
                    </li>
                    `;
                    ul.innerHTML += html;
                })
                
            })


            

        },
        error: function() {
            console.log("nav 실패");
        },
        complete: function() {

            /* #HEADER */
            eventHeader();
            /* END HEADER */
        }
    })
    
})



function eventHeader() {
    
    const headerLayout = document.querySelector('header .layout');
    const menulist = document.querySelectorAll('header .menu-list');
    const aniTargets = document.querySelectorAll('header ul li');

    let timer;
    aniTargets.forEach( aniTarget => {
        aniTarget.addEventListener('mouseenter', function() {
            headerLayout.classList.add('ani-open');
            
            clearTimeout(timer);
            timer = setTimeout(function(){
                if(headerLayout.classList.contains('ani-open')){
                    menulist.forEach( menu => {
                        menu.classList.add('ani-open');
                    })
                }
            }, 400);
        })
    })
    headerLayout.addEventListener('mouseleave', function() {
        clearTimeout(timer);
        menulist.forEach( menu => {
            menu.classList.remove('ani-open');
        })
        
        setTimeout(function(){
            // menulist.forEach( menu => {
            //     menu.classList.remove('ani-open');
            // })
            headerLayout.classList.remove('ani-open');
        }, 400);
    })
    
}