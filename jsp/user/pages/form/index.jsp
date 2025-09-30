

<%-- ex select1에 반응하는 select2 --%>
        <div class="">
            <select name="" id="" class="select option1">
                <option value="1">1</option>
                <option value="opt">opt</option>
                <option value="thing">thing</option>
            </select>
            <select name="" id="" class="select option2">
                <option value="" disabled selected>선택해주세요</option>
                <option data-option1="1" value="2">2</option>
                <option data-option1="1" value="3">3</option>
                <option data-option1="1" value="4">4</option>
                <option data-option1="opt" value="second">second</option>
                <option data-option1="opt" value="forth">forth</option>
                <option data-option1="thing" value="other">other</option>
            </select>

            <script>
                const option1 = document.querySelector('select.option1');
                const option2 = document.querySelector('select.option2');

                option1.addEventListener('change', function(){
                    console.log(option1.value);
                    console.log(option2.value);
                    option2.querySelectorAll('option').forEach( option => {
                        if(option.dataset.option1 == option1.value) {
                            option.style.display = "block";
                        }
                        else {
                            option.style.display = "none";
                        }
                    })
                })
            </script>
        </div>
<%-- // ex select1에 반응하는 select2 --%>


