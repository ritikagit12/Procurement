<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
    <title>Procurement Projections</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html, body {
            height: 100%;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }
		
        .ireps-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
           	background-color: #0b253f;
            padding: 25px 30px;
            color: white;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
        }

        .left-section {
            display: flex;
            align-items: center;
            gap: 15px;
            height: 60px;
        }

        .center-section {
            text-align: center;
            flex: 1;
            transform: translateX(-70px);
        }

        .main-title {
            font-size: 32px;
            font-weight: 600;
            margin-bottom: 5px;
            text-shadow: 0 2px 4px rgba(0, 0, 0, 0.3);
        }

        .sub-title {
            color: #ffd700;
            font-size: 26px;
            font-weight: 600;
            text-shadow: 0 2px 4px rgba(0, 0, 0, 0.3);
        }

        .right-section {
            display: flex;
            align-items: center;
            font-size: 14px;
            color: #ffd700;
            margin-right: 20px;
        }

        .right-section label {
            color: white;
            font-weight: 500;
            margin-right: 10px;
        }

        .language-dropdown {
            background: rgba(255, 255, 255, 0.1);
            color: white;
            border: 2px solid rgba(255, 255, 255, 0.3);
            padding: 8px 15px;
            border-radius: 8px;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .language-dropdown:hover {
            background: rgba(255, 255, 255, 0.2);
            border-color: rgba(255, 255, 255, 0.5);
        }

        /* Main content wrapper */
        .main-content {
            flex: 1;
            display: flex;
            flex-direction: column;
            padding: 55px 0;
        }

        .container {
            width: 90%;
            max-width: 1100px;
            margin: 0 auto;
            background: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            margin-bottom: 30px;
        }

        .header {
           background: linear-gradient(135deg, #0b253f 0%, #1a3a5c 50%, #2a4d78 100%);
            color: white;
            padding: 20px;
            font-weight: 600;
            text-align: center;
            font-size: 22px;
            text-shadow: 0 2px 4px rgba(0, 0, 0, 0.2);
            letter-spacing: 0.5px;
        }

        .form-section {
            display: grid;
            grid-template-columns: 1fr 1fr;
            grid-template-rows: auto auto auto;
            padding: 30px;
            gap: 25px 40px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group:nth-child(1) { grid-column: 1; grid-row: 1; } /* Organization */
        .form-group:nth-child(2) { grid-column: 2; grid-row: 1; } /* Zone */
        .form-group:nth-child(3) { grid-column: 1; grid-row: 2; } /* PL Number */
        .form-group:nth-child(4) { grid-column: 1 / -1; grid-row: 3; } /* Description - full width */
        .form-group:nth-child(5) { grid-column: 2; grid-row: 2; } /* Projection */

        label {
            font-weight: bold;
            margin-bottom: 8px;
            color: #333;
        }

        select, input[type="text"], input[type="number"] {
            padding: 10px;
            font-size: 14px;
            width: 100%;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }

        select:focus, input:focus {
            border-color: #4a73c1;
            outline: none;
        }

        .form-actions {
            padding: 0 30px 30px 30px;
            display: flex;
            justify-content: center;
            gap: 15px;
        }

        button {
            padding: 12px 30px;
            font-size: 14px;
            border: none;
            background-color: #4a73c1;
            color: white;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        button:hover {
            background-color: #365a9b;
        }

        button[type="button"] {
            background-color: #6c757d;
        }

        button[type="button"]:hover {
            background-color: #5a6268;
        }

        /* Table Styles */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 0;
            background: white;
        }

        table th {
            background: linear-gradient(135deg, #2d3748 0%, #1a202c 100%);
            color: white;
            padding: 15px 12px;
            text-align: left;
            font-weight: 600;
            font-size: 14px;
            border-bottom: 3px solid #667eea;
        }

        table td {
            padding: 12px;
            border-bottom: 1px solid #e2e8f0;
            color: #2d3748;
            font-size: 14px;
        }

        table tr:nth-child(even) {
            background: linear-gradient(135deg, #f7fafc 0%, #edf2f7 100%);
        }

        table tr:hover {
            background: linear-gradient(135deg, #e6fffa 0%, #b2f5ea 100%);
            transition: all 0.3s ease;
        }

        .no-data {
            text-align: center;
            padding: 30px;
            color: #718096;
            font-size: 16px;
            font-style: italic;
            background: linear-gradient(135deg, #f7fafc 0%, #edf2f7 100%);
        }

        /* Footer - Always at bottom */
        .footer {
            background-color: #0b253f;
            color: white;
            text-align: center;
            padding: 20px;
            font-family: "Segoe UI", sans-serif;
            font-size: 15px;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-top: auto; /* This pushes footer to bottom */
        }

        .footer img {
            height: 50px;
            vertical-align: middle;
        }

        .footer-text {
            margin-left: 10px;
        }

        @media (max-width: 768px) {
            .ireps-header {
                flex-direction: column;
                padding: 20px;
                text-align: center;
            }

            .center-section {
                transform: none;
                margin: 15px 0;
            }

            .main-title {
                font-size: 26px;
            }

            .sub-title {
                font-size: 22px;
            }

            .form-section {
                grid-template-columns: 1fr;
                grid-template-rows: auto auto auto auto auto;
                padding: 30px 25px;
                gap: 25px;
            }

            .form-group:nth-child(1) { grid-column: 1; grid-row: 1; } /* Organization */
            .form-group:nth-child(2) { grid-column: 1; grid-row: 2; } /* Zone */
            .form-group:nth-child(3) { grid-column: 1; grid-row: 3; } /* PL Number */
            .form-group:nth-child(4) { grid-column: 1; grid-row: 5; } /* Description */
            .form-group:nth-child(5) { grid-column: 1; grid-row: 4; } /* Projection */

            .form-actions {
                padding: 25px;
                flex-direction: column;
                align-items: center;
            }

            button {
                width: 100%;
                max-width: 250px;
            }

            table th, table td {
                padding: 10px 8px;
                font-size: 13px;
            }
            
            .footer {
                flex-direction: column;
                gap: 10px;
            }
        }
        
    </style>
</head>
<body>

<header class="ireps-header">
   
<div class="left-section">
   <img src="<c:url value='/assets/logo.png' />" alt="Emblem" />

</div>

    <div class="center-section">
        <div class="main-title">Government eMarketplace</div>
        <div class="sub-title">Indian Railways E-Procurement System</div>
    </div>

    <div class="right-section">
        <label for="language">Select Your Language</label>
        <select id="language" class="language-dropdown">
            <option value="en">English</option>
            <option value="hi">Hindi</option>
        </select>
    </div>

</header>

<div class="main-content">
    <div class="container">
      
        <form action="${pageContext.request.contextPath}/stock-summary" method="post" onsubmit="return validateForm()">
            <div class="form-section">

                <div class="form-group">
                    <label>Organization <span style="color:red">*</span></label>
                    <select name="organization">
                        <option>Indian Railway</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Zone</label>
                  <select id="zone" name="zone">
    			    <option value="">Select Zone</option>
    			    <c:forEach var="zoneObj" items="${zones}">
    			        <option value="${zoneObj.ouCode}"
    			            <c:if test="${zoneObj.ouCode == param.zone}">selected</c:if>>
    			            ${zoneObj.ouName}
    			        </option>
    			    </c:forEach>
    			</select>
                </div>

                  <div class="form-group">
                    <label>PL Number Start with</label>
                    <input type="text" id="plNo" name="plNo" value="${param.plNo}" />
                </div>

                <div class="form-group">
                    <label>Description</label>
                    <input type="text" id="description" name="description" value="${description}"/>
                </div>

                <div class="form-group">
                    <label>Projection For</label>
                    <div style="display: flex; align-items: center;">
                        <select name="projection">
                            <option>1</option>
                            <option>2</option>
                            <option>3</option>
                        </select>
                        <span style="margin-left: 10px;">Years</span>
                    </div>
                </div>

            </div>

            <div class="form-actions">
                <button type="submit">Submit</button>
                <button type="button"  onclick="closeData()">Close</button>
            </div>
        </form>
        
        <!-- ✅ Stock Summary Table -->
        <c:if test="${not empty summary}">
            <table border="1" cellpadding="8" cellspacing="0" width="100%">
                <tr>
                    <th>PL No</th>
                    <th>NLU</th>
                    <th>Description</th>
                    <th>Avg BAR</th>
                    <th>Total AAC</th>
                    <th>AAC Value</th>
                </tr>
                <c:forEach var="row" items="${summary}">
                    <tr>
                        <td>${row.pl_no}</td>
                        <td>${row.nlu}</td>
                        <td>${row.sdes}</td>
                        <td>${row.avg_bar}</td>
                        <td>${row.tot_aac}</td>
                        <td>${row.aac_value}</td>
                    </tr>
                </c:forEach>
            </table>
        </c:if>

        <!-- ✅ Optional: No Data Message -->
        <c:if test="${empty summary && not empty param.plNo && not empty param.zone && not empty param.description}">
            <div class="no-data">No data found for the given PL No, Zone, and Description.</div>
        </c:if>
    </div>
</div>

<div class="footer">
    <img src="assets/stqc.png" alt="Logo">
    <img src="assets/cris.png" alt="Logo">
    <div class="footer-text">
        Centre For Railway Information Systems, Designed, Developed and Hosted by CRIS
        <strong>Version 7.1.0</strong>
    </div>
</div>

<script>
function validateForm() {
    let plNo = document.getElementById("plNo").value.trim();
    let zone = document.getElementById("zone").value.trim();
    let description = document.getElementById("description").value.trim();

    if (plNo === "" || zone === "" || description === "") {
        alert("Please fill all required fields before submitting.");
        return false; // Form submit stop karega
    }
    return true; // Form submit allow karega
}

function closeData() {
    const table = document.querySelector("table");
    if (table) {
        table.style.display = "none";
    }
    const noData = document.querySelector(".no-data");
    if (noData) {
        noData.style.display = "none";
    }
}

const translations = {
    en: {
        selectLanguage: "Select Your Language",
        mainTitle: "Government eMarketplace",
        subTitle: "Indian Railways E-Procurement System",
        organization: "Organization",
        zone: "Zone",
        plNumber: "PL Number Start with",
        description: "Description",
        projectionFor: "Projection For",
        submit: "Submit",
        close: "Close",
        years: "Years",
        plNoTh: "PL No",
        nluTh: "NLU",
        descTh: "Description",
        avgBarTh: "Avg BAR",
        totAacTh: "Total AAC",
        aacValueTh: "AAC Value",
        noData: "No data found for the given PL No, Zone, and Description."
    },
    hi: {
        selectLanguage: "अपनी भाषा चुनें",
        mainTitle: "सरकारी ई-मार्केटप्लेस",
        subTitle: "भारतीय रेलवे ई-प्रोक्योरमेंट सिस्टम",
        organization: "संगठन",
        zone: "क्षेत्र",
        plNumber: "पीएल नंबर से प्रारंभ",
        description: "विवरण",
        projectionFor: "प्रोजेक्शन के लिए",
        submit: "जमा करें",
        close: "बंद करें",
        years: "साल",
        plNoTh: "पीएल नंबर",
        nluTh: "एनएलयू",
        descTh: "विवरण",
        avgBarTh: "औसत बार",
        totAacTh: "कुल एएसी",
        aacValueTh: "एएसी मूल्य",
        noData: "दिए गए पीएल नंबर, क्षेत्र और विवरण के लिए कोई डेटा नहीं मिला।"
    }
};

function changeLanguage(lang) {
    const t = translations[lang];

    // Header text
    document.querySelector('label[for="language"]').textContent = t.selectLanguage;
    document.querySelector(".main-title").textContent = t.mainTitle;
    document.querySelector(".sub-title").textContent = t.subTitle;

    // Form labels
    document.querySelectorAll(".form-group label")[0].innerHTML = t.organization + ' <span style="color:red">*</span>';
    document.querySelectorAll(".form-group label")[1].textContent = t.zone;
    document.querySelectorAll(".form-group label")[2].textContent = t.plNumber;
    document.querySelectorAll(".form-group label")[3].textContent = t.description;
    document.querySelectorAll(".form-group label")[4].textContent = t.projectionFor;

    // Years span
    document.querySelector(".form-group:nth-child(5) span").textContent = t.years;

    // Buttons
    document.querySelector('button[type="submit"]').textContent = t.submit;
    document.querySelector('button[type="button"]').textContent = t.close;



    // No data message if exists
    const noDataDiv = document.querySelector(".no-data");
    if (noDataDiv) noDataDiv.textContent = t.noData;
}

document.getElementById("language").addEventListener("change", function() {
    changeLanguage(this.value);
});
</script>



</body>
</html>