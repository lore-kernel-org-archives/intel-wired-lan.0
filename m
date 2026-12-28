Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075B3606A682
	for <intel-wired-lan@archiver.kernel.org>; Mon, 28 Dec 2026 03:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=M0QyF5UF;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O6oqY/WR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D13CF80962;
	Mon, 28 Dec 2026 03:03:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UiHmyQSedRVf; Mon, 28 Dec 2026 03:03:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 206FC80994
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798427034;
	b=UognFwRELEA+YzC8lMin+hOVU+tvKWkJMfhjzNgNX+WwHESJ1uX06j/GPsotNKJLnPJH
	 3cJD4bjmKEbNv2CGO2cSMYSaxbx576Mv2Jr2zlks8ez8ShB9cEU8ZIjpDsvmKkZgRqvgL
	 P/8yXQfKwKcBGD/qmhgUXkdh+8gU+vRpekh8EujAijWtHL62QYiFJEuQc7b4CygVOj9MP
	 J6JViSXJCIfZf/gDebATDILf5MFJnzYYb7Vbz8sPUy3Ck1ISApTSmN6UnKinBLJcrz7/T
	 5Y3ejNV1fz221RLAkETvmE1JkW+kcfO0K4jLON64p8nvm9Y0hgMzUr6dVb1i13JcKGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798427034;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=HdnTn5kr79uWnFWqxfWXoNXd9q+wZjskCYuDxDAmdCA=;
	b=COc50dvbYXQFhjNxOlBt8ZaRHNfuiOatCgEAJXMfzmXLOkYnEVpCzTJXT5tdqU+ahlr6
	 fSWbfFEJN1+mG3F8qgY/YtB3ZenhSi5wVCbS7qTA5rbqeLwExLbXbz3pjZ0onDzs5yMpc
	 m+yYtDET5IY8PkNHeDzkfunM3vxI98Kag/+ft94fFuz1I9V/7cX+rjDxroWBX+DtPoujx
	 3KMAqXStDZqi26TVuSxVB+/l8xAlt6qMURmHr67Lp2Hqdqwfi8IxiuR9wXtvAvPoUpNwl
	 tsBv7ygT/HqtPreCyGpZOf28wkNBDlVrJmUVe8Tgs2vM/1LK+fKW5Lcyep9yPLKSTzA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798427034;
	bh=HdnTn5kr79uWnFWqxfWXoNXd9q+wZjskCYuDxDAmdCA=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=M0QyF5UFnSoTmf1DPSnpirARZsKFBUtbMg2q5k65WQZPH3xujtMKQF16LbS4cbV9a
	 3NZDJn4N5dUml/JWbgNoAQ47PpAJTlNEAgmorwy1l8fRTJnjRBZ4MtpfYDJUYPEh+7
	 FMpwnjX7mPaPaYcKTg/valdGa30DQdf600Z4zhGUL+xE9S2awb+G10eMbk6na1531i
	 +fpA6Frr9WQkL/M25WQAff0JURiI2qUE9FkXINfBGUnnK5TyRTTVooXEkWlSrSlOX0
	 YUaNFlr+AXDGP3DXWYX84+F7JAQa+JAZdRHxGRxizUTeh8XVK1jZ6j1q8dLJbFVGjU
	 6VM7cvR0Y5lFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 206FC80994;
	Mon, 28 Dec 2026 03:03:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5663143
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 03:03:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3AB16403B5
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 03:03:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e8mLOwFQt2LW for <intel-wired-lan@lists.osuosl.org>;
 Mon, 28 Dec 2026 03:03:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 49D1E403AE
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.13;
 helo=mgamail.intel.com; envelope-from=chwee.lin.choong@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=O6oqY/WR
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 49D1E403AE
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 03:03:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798427032; x=1829963032;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=HdnTn5kr79uWnFWqxfWXoNXd9q+wZjskCYuDxDAmdCA=;
 b=O6oqY/WRiZfwPR/Li6hUekUqOtjiHn+qgWwRG+QSr10wD2Zdjqazxnls
 eh5SGJUnyYpFlETT/3EcK+/3VwVvwJlyn25KsVaG6tl6TVslQ6eOoD0V7
 SeeYFxA0n55ZhwpJpOYSahgDl4GOGsG+D6jUZK/9wjAaKUwKdAmy9uN6p
 DucZlp7nsq8JopdjHxFeSiTZcCUW4ln0YJTE2zcxEZEcrea6unc6joP/o
 zZmyGzYURizlTd17QunHAWtLX2R/vr0oex1Fup6gWSXIum/PLcQwz+WwM
 j5/3F3hfTKH+2BgoaxkV+RyJsyxYYwZ8GiYOJV1PL7gt3UqpAGQ0myKtt g==;
X-CSE-ConnectionGUID: h5brA7YvTz2fhI0GM5QOjA==
X-CSE-MsgGUID: yF424hXAS4udg+O4DOFE4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7357638"
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; 
   d="scan'208";a="7357638"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 27 Dec 2026 19:03:50 -0800
X-CSE-ConnectionGUID: HFJEg0ZtToGch+v9w8SWiQ==
X-CSE-MsgGUID: 25t66cQlSW+hlGJpNOTpYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,130,1794902400"; d="scan'208";a="22075170"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 27 Dec 2026 19:03:49 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 27 Dec 2026 19:03:48 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 27 Dec 2026 19:03:48 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.24) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 27 Dec 2026 19:03:47 -0800
Received: from SN7PR11MB6826.namprd11.prod.outlook.com (2603:10b6:806:2a1::13)
 by CY8PR11MB7241.namprd11.prod.outlook.com (2603:10b6:930:94::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 03:03:44 +0000
Received: from SN7PR11MB6826.namprd11.prod.outlook.com
 ([fe80::9ca5:4de1:8068:3e26]) by SN7PR11MB6826.namprd11.prod.outlook.com
 ([fe80::9ca5:4de1:8068:3e26%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 03:03:44 +0000
From: "Choong, Chwee Lin" <chwee.lin.choong@intel.com>
To: Vadim Fedorenko <vadim.fedorenko@linux.dev>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, Richard Cochran <richardcochran@gmail.com>,
 "Gomes, Vinicius" <vinicius.gomes@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>
Subject: RE: [PATCH iwl-net 1/3] igc: restore PTP frequency adjustment after
 reset
Thread-Topic: [PATCH iwl-net 1/3] igc: restore PTP frequency adjustment after
 reset
Thread-Index: AQHdk8gGDNFswLwJQ0mzveBU5I7cArdxu0DQ
Date: Mon, 28 Dec 2026 03:03:44 +0000
Message-ID: <SN7PR11MB682634C020A7F74A26541847DA22A@SN7PR11MB6826.namprd11.prod.outlook.com>
References: <20261224131856.2169324-1-chwee.lin.choong@intel.com>
 <20261224131856.2169324-2-chwee.lin.choong@intel.com>
 <862e0876-0451-49d7-9b44-ba1127d5608b@linux.dev>
In-Reply-To: <862e0876-0451-49d7-9b44-ba1127d5608b@linux.dev>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SN7PR11MB6826:EE_|CY8PR11MB7241:EE_
x-ms-office365-filtering-correlation-id: ec21c122-10ec-435b-0b27-08df648f2f5b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|11063799006|4143699003|56012099006|261009223027099003|38070700021|18002099003|22082099003|261026140227099003|261102123227099003|261026121527099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: n/Yk6CzYvdkjIVKtPx6CihTVchbiv+zjCYP+IpLAnnmMjxTcOwQYmlasURM2cjAX170sP2XhsRK9Ism5YzN4rQknOHCp7WCYTSv/0YHoj7TwM9HE1eVVOErLAcxEzLHoolTSzYcIeRBQK3RIKjb0Xb5jO6Ewkj4IpqgiCdG5nJPrGw4qrl/Efk4+O3g6wrBtU26x2Zc4fiyvLLDuMFEu8JFOcgPWPmqAXGR2GiPvA3tb8x9Yd3orMhVr07KJvFq9C6lDWxUWk7hJiZF/X7bf9f7GEDoryKbyUpca6e5soTkOzpihzuKOWsX2x/lxAgEgFEXb5yZxW/+b0mFGIhF11wuk9ukewv+x2rX4E3MmnOfcEEHzxoBE8LsQRHAQPs7rD8dWlbZtt2l+jADUe0+C3sN51DlIVKup6nwFVkEubFQXqwHLq6dxFGlH7bkWiNtY0cf14cqexSUfuxnu7CeYRglJl9Sa7rqyhkyKZyiQIzDJe/yIE8Cj/5eMKb7gqz2U2f+m3iFd0BmHiJjHFB022qScFD37TUZMtDQpPkHywzo/UtIisjrnVcs39Te1fIkshsDJYzX/r1VleJm9kdVu6acLMpjygXi6sFsqOrzQ9j2ztOZnKnfsSFnlQY1Iv7fSMHMvJUD0xzo4nCAEAVb9CaOlZDvrIHNTeWZftv6luM7SVLusl/gybCh2wFkEVxJ/FGBAWyPipG1ICY9TgTmfpwtRC/Wgj7emp+VvOd5n9V4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR11MB6826.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(261009223027099003)(38070700021)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Y3YvQWpSUGthNVhWTTI1UVZqZXh2ZkxJZlFvbFN4OElJekY1SUZReGI4Qlls?=
 =?utf-8?B?VnI4M2VsV2hlYm45emt1SmpFRHUwTWt0blJ0TmRXUWxQR3ByQkN5ek9tdlBq?=
 =?utf-8?B?OUlreHV4UmhGbzAybUVsY24vaVp2TnZ6eHFyeTlGWlNwYU9qcWRtaE0vOHNi?=
 =?utf-8?B?Y2ptcVNtU3JPTjhnaDZHNGhWNDYwTkxHZDc4VkgvQnhVS1Y0dDAvM3E0RmZD?=
 =?utf-8?B?MjF6allSTSs3M1VKcVhkNXJRU3hzNXZjZndlakxKS21ROHN4RVYxbnBLMm5y?=
 =?utf-8?B?c1NUaGV1WndMVllJdkRscVVFMEsxRWZ0cU0vb05ZaExsOVVGS1RiYUlrZHo5?=
 =?utf-8?B?Q3BITmJvelZ5OSs0YWtCZDNjbWduMU9SaHF2Q1BZZTlQeGMxWTBJUDJka21Z?=
 =?utf-8?B?ZWNPQUZUS0pGRi9VQkJka0ZLSE5IQXg5REZzalVWUjZiSGFSeGEzNnJ6ampU?=
 =?utf-8?B?cVpKV1hZNUR4OE4yUXpMZk9ZSFhRRnJpc0VKNUQ1bXdsUXE1cWlsQVcyNjJz?=
 =?utf-8?B?U1FVQ05BM0cxZ002QUpaV2NSNDFZcWl2NU1sOEhmbzVDaTBycEhBNVp0WHZm?=
 =?utf-8?B?UmQxelRoNkhCSU5ieWtHellaSzlDZzgwMEErc2tCc21qd3VSbFY1ZUpRY2Zh?=
 =?utf-8?B?ZjJBSHdZNktHWHJhbjc4Tm9EM21aRWxRRnJDSmxwdjBNTnRRdkNzQXFkV2Jm?=
 =?utf-8?B?cG0zVnA0MkNFQ0VHYVhmVUpSTU1FTThhSi90VW44YUt3dTFTcFV6dGhxVXB0?=
 =?utf-8?B?M0NOUFFvNTZ0RDZvdFJDQ3Q5RUo2Q0pTM2YzbEFvRXhPTTMzcUdVQ1FBOFNa?=
 =?utf-8?B?ck83RVNjdlYyVkRnc05OYTkrNVhiUE5oYjRaOXAvQVR3S095WUJ2MEw3c05q?=
 =?utf-8?B?a3VZTGR2VzhKRTJkb2ZwZlVYaDREc25LWE9Ud09SYjMyQXB5Vyt4OXAwOTEv?=
 =?utf-8?B?Q3o5NklNaTRpazRBaGRkY3VNQjRzOFFsa2lLK0ZsRDVnSnNmUEJ6TUl4WllO?=
 =?utf-8?B?TElXdjlpS2l6cnZodXVDSWordnU3d0hMeWJvemdFRktaR1VUUVFsQVBjYzJO?=
 =?utf-8?B?MTM3OWZQZVptWks5bGZoSENsV3RIbVpSVHBlYU5iVXQveDBIci9MMW0xTmFB?=
 =?utf-8?B?WWRld0cyWW92aE8zVEFTTGgzSStTTDliT1VCQWFxOVpsY09kdUdHdy90Mk5F?=
 =?utf-8?B?ZkFnQjZQK0tlMEpkOE1CaXU3dU9menFlL0hLM01QV3VUU3pvNXd3b2hoclYw?=
 =?utf-8?B?L0RqWHhtVldBTFJDRkZxSGdRZEtVU0s1eFdPeVlLSjhiN3lLUWEwL0Q5NW80?=
 =?utf-8?B?OFBjUEV5UXU1SHIxakYwR1hINjhuS1I2NE51R2FwNGZKZXlIMWZMVis4bXJW?=
 =?utf-8?B?VU9pVStqVXA5Y2VHNFQ5eW43eE42ZjR6UG1ZQktLMndYVVI0Q3lBVG1TTjlM?=
 =?utf-8?B?dTA4SW0wbkFOZ3JzT1pXVUxZUWFJdm14bjI5WGZRdzNIcGFUU3BjaDdUMWpr?=
 =?utf-8?B?bHEzRy9aZkNDekNvRHZVZUNPYW5NRGRmcnlXMVo3YzJWUjlPcHVBSWpVek1p?=
 =?utf-8?B?eC9URTZURUpSZmVIWC83V3V1c3E2clQ0dlN3RVk1dzdLUmNuWitWNmV6UGVP?=
 =?utf-8?B?RWtXamMwdVczR1RpdDkvM1g3Vlloc1IvcC80T3djN3p6N2Y1bytMUmtNSnZK?=
 =?utf-8?B?MGo5eVZnNXJoRUFscjR2RE05SmM2QnlMUE5PYkNlRzU4MXY3RnU3dHdqZk9B?=
 =?utf-8?B?aTd5UU9BUWVrWHVHKzcyQ3B5UDFZb1dwWmZ3WFZsS0l2TWt5T0VveHdtcnlO?=
 =?utf-8?B?SlBSMDY4dW9yc28vbUhjL3RVM3dRdk82NU12czQ2aTIxOFBJL3BsdXpVN28x?=
 =?utf-8?B?bjdaeDdLRlBTbExoT1Fhb0xlTlhvY0huUUkrRzZhdnpMQmdnanNNNjNPZ2ZC?=
 =?utf-8?B?eHJMb1QreHdoT1RWS1lkcWNnd0tUUVZMOVFyOFJZQ0NDR29vWXVVR2t1dS9O?=
 =?utf-8?B?OWcxa05yODQ4SDBITWptSS9KMTYwMHBJL1Q5TUdjd3RiZDVSVjVxY3g5S1By?=
 =?utf-8?B?LytsRzNMUUlQaXZTd3BwVDJ2VjRnNXRWWGk1aUJrbWNOT2dwVGNud0VpUVNS?=
 =?utf-8?B?Yk9YYXRhRS94R1JERzBocTZVekRlMDBKNHVwM2pJNHZWSWFSQmx2aG5ySC9R?=
 =?utf-8?B?MmtibGFMVVJYa0JYSDBWbmZjQ2lwOEdEQWM5TGl6SFprNnRVYjNYbkh0bFBC?=
 =?utf-8?B?TjU0and6YVNFcEFuZzBHdzFleXdYSXdDNVpsN1RGaVhJWjdvR1M1NVJGaVJr?=
 =?utf-8?B?WHE4Qms1MHQzSm05YmxvNEN3YkNxK3VjaGlMTEFrOWVrMmVDSVordz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: QurOKCx+GVULroWvYUiO3gGh9dz4NXxfk+hG4r+Isp6M5GsYJl2WvMUV6Jm3NCNwxqen/9cA5aIjXQVhB3U22VIS4kaIhqyw45ktbZzVBPlztC/eHh7lD3Ce0OJ1ERr6sdvBJ/LPBplTVJsKaxHAV9VZ/MUcG25DfCr72XPYDFuWlME6LzY673y1EjViLXOSpN5F9cHuRsI9JARHU14IEUMI2Iba5FfTVI8id4RNZUZCqkFk4EL6u+1yM80QqhHZlDvMwPpvFuj7wP8x0q7EkFdJG6qTaw1hrNSEulvGSgNGrZQQYlp0/oVVqcaXW+nIP8BUqa27eNQ7X25CMss1eg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SN7PR11MB6826.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec21c122-10ec-435b-0b27-08df648f2f5b
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 03:03:44.7085 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: O7o4Gx433J9SkiOonzCjJGs9aQhyl45TN1MwT0A9W0oNIrYlGFzNlgzXSiczRhqjZnMbLHL/vlt3mOSvI/rxFVDbOV9BbAe6rPH5qMWDMAY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7241
X-OriginatorOrg: intel.com
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQpPbiBGcmlkYXksIERlY2VtYmVyIDI1LCAyMDI2IDEyOjU4IEFNLCBWYWRpbSBGZWRvcmVua28g
PHZhZGltLmZlZG9yZW5rb0BsaW51eC5kZXY+IHdyb3RlOiANCj4NCj5PbiAyNC8xMi8yMDI2IDEz
OjE4LCBDaHdlZS1MaW4gQ2hvb25nIHdyb3RlOg0KPj4gaWdjX3Jlc2V0KCkgY2FsbHMgcmVzZXRf
aHcoKSwgd2hpY2ggY2xlYXJzIHRoZSAxNTg4IHRpbWVyIHJlZ2lzdGVycy4NCj4+IGlnY19wdHBf
cmVzZXQoKSB0aGVuIHJlc3RvcmVzIHRoZSBQSEMgdGltZSwgYnV0IG5vdCBUSU1JTkNBLg0KPj4N
Cj4+IFRJTUlOQ0EgaG9sZHMgdGhlIGZyZXF1ZW5jeSBjb3JyZWN0aW9uIHNldCBieSBpZ2NfcHRw
X2FkamZpbmVfaTIyNSgpLg0KPj4gSXRzIHZhbHVlIGFmdGVyIHJlc2V0IGlzIDAsIHdoaWNoIG1l
YW5zIG5vIGNvcnJlY3Rpb246IHRoZSBQSEMga2VlcHMNCj4+IHJ1bm5pbmcsIGJ1dCBhdCB0aGUg
cmF3IG9zY2lsbGF0b3IgcmF0ZS4gSXQgZHJpZnRzIHVudGlsIHRoZSBQVFAgc2Vydm8NCj4+IGNv
cnJlY3RzIGl0IGFnYWluLCBzbyBldmVyeSByZXNldCBjYXVzZXMgYSBmcmVxdWVuY3kganVtcC4g
VGhpcw0KPj4gaGFwcGVucyBvbiBpbnRlcmZhY2UgZG93bi91cCBhbmQgb24gbGluayBzZXR0aW5n
IGNoYW5nZXMgd2l0aCAiZXRodG9vbCAtcyIuDQo+Pg0KPj4gU2F2ZSB0aGUgdmFsdWUgaW4gYWRq
ZmluZSBhbmQgd3JpdGUgaXQgYmFjayB0byBUSU1JTkNBIGluDQo+PiBpZ2NfcHRwX3Jlc2V0KCku
IFRoZSBkcml2ZXIgY2FuIGtlZXAgaXRzIG93biBjb3B5IGJlY2F1c2Ugb25seQ0KPj4gc29mdHdh
cmUgc2V0cyBUSU1JTkNBLiBUYWtlIHRtcmVnX2xvY2sgaW4gYWRqZmluZSBzbyBpdCBjYW5ub3Qg
cmFjZQ0KPj4gd2l0aCB0aGUgcmVzdG9yZS4NCj4+DQo+PiBBdCBwcm9iZSwgYWRqZmluZSBoYXMg
bm90IGJlZW4gY2FsbGVkIHlldCwgc28gcHRwX3RpbWluY2EgaXMgMC4NCj4+IGlnY19wdHBfcmVz
ZXQoKSB0aGVuIHdyaXRlcyAwIHRvIFRJTUlOQ0EuIFRoaXMgaXMgdGhlIHNhbWUgdmFsdWUgdGhl
DQo+PiByZWdpc3RlciBoYXMgYWZ0ZXIgcmVzZXQsIHNvIHRoZSBQSEMgYmVoYXZlcyBhcyBiZWZv
cmUgdGhpcyBwYXRjaC4NCj4+DQo+PiBUZXN0ZWQgb24gSTIyNi1MTSB3aXRoIHBoY19jdGwgZnJv
bSBsaW51eHB0cCB2NC40OiBzZXQgdGhlIGZyZXF1ZW5jeQ0KPj4gdG8NCj4+ICsxMDAgcHBtLCB0
aGVuIHJlc2V0IDUgdGltZXMgd2l0aCAiZXRodG9vbCAtcyIgYW5kIDUgdGltZXMgd2l0aA0KPj4g
aW50ZXJmYWNlIGRvd24vdXAuIFdpdGhvdXQgdGhpcyBwYXRjaCwgdGhlIFBIQyBkcmlmdCBhZ2Fp
bnN0DQo+PiBDTE9DS19SRUFMVElNRSBjaGFuZ2VkIGJ5IDk5LjkgcHBtIGFmdGVyIGV2ZXJ5IHJl
c2V0LCBzbyB0aGUgd2hvbGUNCj4+IGFkanVzdG1lbnQgd2FzIGxvc3QuIFdpdGggaXQsIHRoZSBk
cmlmdCBjaGFuZ2VkIGJ5IGxlc3MgdGhhbiAwLjEgcHBtLg0KPj4NCj4+IEZpeGVzOiA1ZjI5NTgw
NTJjNTggKCJpZ2M6IEFkZCBiYXNpYyBza2VsZXRvbiBmb3IgUFRQIikNCj4+IFNpZ25lZC1vZmYt
Ynk6IENod2VlLUxpbiBDaG9vbmcgPGNod2VlLmxpbi5jaG9vbmdAaW50ZWwuY29tPg0KPj4gLS0t
DQo+PiAgIGRyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYy9pZ2MuaCAgICAgfCAxICsNCj4+
ICAgZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWdjL2lnY19wdHAuYyB8IDYgKysrKysrDQo+
PiAgIDIgZmlsZXMgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCspDQo+Pg0KPj4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYy9pZ2MuaA0KPj4gYi9kcml2ZXJzL25ldC9l
dGhlcm5ldC9pbnRlbC9pZ2MvaWdjLmgNCj4+IGluZGV4IDE3ZjIxM2NjOTNlNC4uZTQyNzA0N2Rm
NzcxIDEwMDY0NA0KPj4gLS0tIGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWdjL2lnYy5o
DQo+PiArKysgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZ2MvaWdjLmgNCj4+IEBAIC0z
MjcsNiArMzI3LDcgQEAgc3RydWN0IGlnY19hZGFwdGVyIHsNCj4+ICAgCXN0cnVjdCB0aW1lY291
bnRlciB0YzsNCj4+ICAgCXN0cnVjdCB0aW1lc3BlYzY0IHByZXZfcHRwX3RpbWU7IC8qIFByZS1y
ZXNldCBQVFAgY2xvY2sgKi8NCj4+ICAgCWt0aW1lX3QgcHRwX3Jlc2V0X3N0YXJ0OyAvKiBSZXNl
dCB0aW1lIGluIGNsb2NrIG1vbm8gKi8NCj4+ICsJdTMyIHB0cF90aW1pbmNhOyAvKiBMYXN0IFRJ
TUlOQ0Egc2V0IGJ5IGFkamZpbmUsIHJlc3RvcmVkIG9uIHJlc2V0DQo+PiArKi8NCj4+ICAgCXN0
cnVjdCBzeXN0ZW1fdGltZV9zbmFwc2hvdCBzbmFwc2hvdDsNCj4+ICAgCWNsb2NraWRfdCBzbmFw
c2hvdF9jbG9ja19pZDsNCj4+ICAgCXN0cnVjdCBtdXRleCBwdG1fbG9jazsgLyogT25seSBhbGxv
dyBvbmUgUFRNIHRyYW5zYWN0aW9uIGF0IGEgdGltZQ0KPj4gKi8gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvbmV0L2V0aGVybmV0L2ludGVsL2lnYy9pZ2NfcHRwLmMNCj4+IGIvZHJpdmVycy9uZXQvZXRo
ZXJuZXQvaW50ZWwvaWdjL2lnY19wdHAuYw0KPj4gaW5kZXggYjQwYWJhOWFiNjg1Li45ODYyOTUz
MjNmYjUgMTAwNjQ0DQo+PiAtLS0gYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZ2MvaWdj
X3B0cC5jDQo+PiArKysgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZ2MvaWdjX3B0cC5j
DQo+PiBAQCAtNDksNiArNDksNyBAQCBzdGF0aWMgaW50IGlnY19wdHBfYWRqZmluZV9pMjI1KHN0
cnVjdCBwdHBfY2xvY2tfaW5mbw0KPipwdHAsIGxvbmcgc2NhbGVkX3BwbSkNCj4+ICAgCXN0cnVj
dCBpZ2NfYWRhcHRlciAqaWdjID0gY29udGFpbmVyX29mKHB0cCwgc3RydWN0IGlnY19hZGFwdGVy
LA0KPj4gICAJCQkJCSAgICAgICBwdHBfY2Fwcyk7DQo+PiAgIAlzdHJ1Y3QgaWdjX2h3ICpodyA9
ICZpZ2MtPmh3Ow0KPj4gKwl1bnNpZ25lZCBsb25nIGZsYWdzOw0KPj4gICAJaW50IG5lZ19hZGog
PSAwOw0KPj4gICAJdTY0IHJhdGU7DQo+PiAgIAl1MzIgaW5jYTsNCj4+IEBAIC02NSw3ICs2Niwx
MCBAQCBzdGF0aWMgaW50IGlnY19wdHBfYWRqZmluZV9pMjI1KHN0cnVjdCBwdHBfY2xvY2tfaW5m
bw0KPipwdHAsIGxvbmcgc2NhbGVkX3BwbSkNCj4+ICAgCWlmIChuZWdfYWRqKQ0KPj4gICAJCWlu
Y2EgfD0gSVNHTjsNCj4+DQo+PiArCXNwaW5fbG9ja19pcnFzYXZlKCZpZ2MtPnRtcmVnX2xvY2ss
IGZsYWdzKTsNCj4+ICsJaWdjLT5wdHBfdGltaW5jYSA9IGluY2E7DQo+PiAgIAl3cjMyKElHQ19U
SU1JTkNBLCBpbmNhKTsNCj4+ICsJc3Bpbl91bmxvY2tfaXJxcmVzdG9yZSgmaWdjLT50bXJlZ19s
b2NrLCBmbGFncyk7DQo+DQpIaSBWYWRpbSwNCg0KPnNjYWxlZF9wcG0gaXMgc3RvcmVkIGFzIGFk
YXB0ZXI6OnB0cF9jbG9jazo6ZGlhbGVkX2ZyZXF1ZW5jeS4gd2h5IGRvIHlvdQ0KPm5lZWQgYW5v
dGhlciBzdG9yYWdlLCBhbmQgbG9ja2luZyBqdXN0IHRvIHJlY292ZXIgdGhlIHZhbHVlPw0KPg0K
ZGlhbGVkX2ZyZXF1ZW5jeSBpcyBpbiBzdHJ1Y3QgcHRwX2Nsb2NrLCB3aGljaCBpcyBwcml2YXRl
IHRvIHRoZSBQVFANCmNvcmUgKGRyaXZlcnMvcHRwL3B0cF9wcml2YXRlLmgpLiBEcml2ZXJzIGNh
bm5vdCByZWFkIGl0LCBhbmQgSSBjb3VsZA0Kbm90IGZpbmQgYSBnZXR0ZXIuIFRoZSBjb3JlIG9u
bHkgc2V0cyBpdCBhZnRlciBhIHN1Y2Nlc3NmdWwgYWRqZmluZSgpDQphbmQgZG9lcyBub3QgcmUt
YXBwbHkgaXQgYWZ0ZXIgYSBkcml2ZXIgcmVzZXQuIGUxMDAwZSBkb2VzIHRoZSBzYW1lIGFzDQp0
aGlzIHBhdGNoOiBpdCBzYXZlcyB0aGUgdmFsdWUgaW4gYWRhcHRlci0+cHRwX2RlbHRhIHVuZGVy
IHN5c3RpbV9sb2NrDQphbmQgcmUtYXBwbGllcyBpdCBpbiBlMTAwMGVfc3lzdGltX3Jlc2V0KCku
DQoNCmFkamZpbmUoKSBjYW4gYmUgY2FsbGVkIGZyb20gdXNlciBzcGFjZSAocGhjMnN5cywgcHRw
NGwpIGF0IGFueSB0aW1lLA0KaW5jbHVkaW5nIHdoaWxlIGlnY19wdHBfcmVzZXQoKSBydW5zIG9u
IHRoZSBuZXRkZXYgcGF0aC4gVGhlIGxvY2sga2VlcHMNCnRoZSBzYXZlZCB2YWx1ZSBhbmQgVElN
SU5DQSBjb25zaXN0ZW50LCBzbyB0aGUgcmVzZXQgYWx3YXlzIHJlc3RvcmVzDQp0aGUgbGF0ZXN0
IHZhbHVlLg0KDQpUaGFua3MsDQpDTA0KPj4NCj4+ICAgCXJldHVybiAwOw0KPj4gICB9DQo+PiBA
QCAtMTMyOSw2ICsxMzMzLDggQEAgdm9pZCBpZ2NfcHRwX3Jlc2V0KHN0cnVjdCBpZ2NfYWRhcHRl
ciAqYWRhcHRlcikNCj4+DQo+PiAgIAlzd2l0Y2ggKGFkYXB0ZXItPmh3Lm1hYy50eXBlKSB7DQo+
PiAgIAljYXNlIGlnY19pMjI1Og0KPj4gKwkJd3IzMihJR0NfVElNSU5DQSwgYWRhcHRlci0+cHRw
X3RpbWluY2EpOw0KPj4gKw0KPj4gICAJCXRpbWFkaiA9IHJkMzIoSUdDX1RJTUFESik7DQo+PiAg
IAkJdGltYWRqIHw9IElHQ19USU1BREpfQURKVVNUX01FVEg7DQo+PiAgIAkJd3IzMihJR0NfVElN
QURKLCB0aW1hZGopOw0KDQo=
