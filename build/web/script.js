function login(){

    let role = document.getElementById("role").value;

    if(role == "Teacher"){

        window.location.href = "teacher_dashboard.html";

    }

    else if(role == "Admin"){

        window.location.href = "admin_dashboard.html";

    }

    else{

        window.location.href = "govt_dashboard.html";

    }

}


