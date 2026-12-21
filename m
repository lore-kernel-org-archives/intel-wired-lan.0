Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F87606A338
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 09:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=PYnuAiqt;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T4jxpnX/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 77DF860641;
	Mon, 21 Dec 2026 09:36:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mctBkW9ry_K1; Mon, 21 Dec 2026 09:36:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D73A360622
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797845781;
	b=OrQ6O7gbR0011YtSyJ9jkgYj3+NhzwIegKYjI2p5OBslGQWPZzAnv0FNP7Jh/se5iR+4
	 7/5RqLIhwKpb5fi0/ZqP0Ac07BwiTMIvhyrsG/IQhSvLE8fFe3PTSJyfnncQwRrOsAS/b
	 YuqR3nDQuiAWRUJQvRlY6Bn+soD9fdV6N14nsNspdpTKBe6hYFVtV7eUZjxH3s5xXJIaI
	 osuN28AVfXkDUUTMS+b+xVW/Uu7kmt/UNckuElKM2XherfPb7T5CoCClEqV4OoG5luzat
	 iVxIqvp9xoNS9P8UKX/nVsSZq7KsoUluETeTdqRiAq4cHY0bIM2Bb7gKvxcQ+Hkjc4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797845781;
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
	bh=u0CNi46+0Hkt7VxkUbGcdVKD78dcAZt5+XLVsIfZp6U=;
	b=PPvndWMJQDUwFjDHVOpLVJ3sEFqz47Y1BresXpbJxG1YHXyj9M24+fwp4lf33LLECxqZ
	 lJus+B2/62Yqex4k6/zsSf5pMPeC0uCEZt1DrwI0A4goG+dYRgXxAYNaUlc8BaywTv0Mx
	 cuQ39wzeF5e0eOeQ0/CyC+qsBVAgNnU5xtchrt3WDbVJ6sdjdwW+V5QQY27JUeNDWl44k
	 cBJHBhEujuYZZMzpMQDP2gqyTttV+lsNE70DV1CNsQgitqSFpamXZRoYY9cWLmgCCaoev
	 1Rm3WQ8l066261z1MuPmzFBYwiP+K0eDJGLIOR5PArqjTA+2IxmeMMjkw8k5AxuK1yA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797845781;
	bh=u0CNi46+0Hkt7VxkUbGcdVKD78dcAZt5+XLVsIfZp6U=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PYnuAiqtlat9LEmh7Tuzv9j17UtX+kGBPq3cR6+5dtuIRL2ODv0J1H3MnAjHHoBjl
	 0AaCJmZVXOI0VqtniyMDC4zIpnR4ygGQU5SwhDS8lVyyJ4JNHeQYkmJ5U2/eIZKr2q
	 CdrLuNXcgeuc38IFR39lT48hgNRNKDDTRZePiYN1YJrAhotfQmWBk1UnD70ee9u+T+
	 zT3B0ja3OKaUaF+Rz2d+4M/J4tM5z0dovKZgvo1g2UWXOi8WVjN/1MbF7jNFohKoRA
	 +B56UQPTIJWznAgo/37D/Hbwi9BqIbCjCqeyVaPyFCYI2j6+cZP7S90rRRY6SUHQ6d
	 LlbgdrX9QVbzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D73A360622;
	Mon, 21 Dec 2026 09:36:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C500330
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 09:36:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 59A1B80CA3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 09:36:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kTthFke3W2Ui for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 09:36:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AF7CF80C88
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.7
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.7;
 helo=mgamail.intel.com; envelope-from=jedrzej.jagielski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=T4jxpnX/
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AF7CF80C88
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 09:36:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797845780; x=1829381780;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=u0CNi46+0Hkt7VxkUbGcdVKD78dcAZt5+XLVsIfZp6U=;
 b=T4jxpnX/12zPuzhhfmEP/LY96CqEkYLpbqW9bbNo3rUhvLf7a8fvgk55
 PeJwZs0Pf8urxKIC2iFejECVQVfJBZCHdgeS7iIRwZdMeI+RgdIKCpn9r
 tBNhjgRVJIWogoncUUA5rWbUahn34ABCo5MEwwsRhAviTW8Jshnac5eyu
 QSzG4lQbjdwLy1qOdE5/daU8SG10912qa906OEPNIC0JiGw/wyxF8JVT+
 fS3LjFbUI4JsOsW5l41x+6fwacAak4dg0wLNSAmTiO56Hn0QI7wlMqRGf
 U884A1d2Qv4UKi03LjQII5cDz0e+gY6JiN5QhvCswniqi/rRYirdBDQBU A==;
X-CSE-ConnectionGUID: PHC9W4QySqyls/dpFuNQWQ==
X-CSE-MsgGUID: Rc3pLWH4SGqx1W8DtrHcog==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6788636"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6788636"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:36:18 -0800
X-CSE-ConnectionGUID: uOnynnxTQzueGO5fw9gmlw==
X-CSE-MsgGUID: PX6PKuJAQpC3hjwVj60Now==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18938073"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:36:17 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:36:16 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 01:36:16 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.17) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:36:16 -0800
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by IA1PR11MB9496.namprd11.prod.outlook.com (2603:10b6:208:5b3::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:36:13 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0731.005; Mon, 21 Dec 2026
 09:36:13 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: James Widner <jameswidner2@gmail.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Keller, Jacob E" <jacob.e.keller@intel.com>
CC: "Lobakin, Aleksander" <aleksander.lobakin@intel.com>, "Fijalkowski,
 Maciej" <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "Loktionov, Aleksandr"
 <aleksandr.loktionov@intel.com>, "Kubalewski, Arkadiusz"
 <arkadiusz.kubalewski@intel.com>, Harshitha Ramamurthy
 <harshitha.ramamurthy@intel.com>, Przemyslaw Patynowski
 <przemyslawx.patynowski@intel.com>, Avinash Dayanand
 <avinash.dayanand@intel.com>, Jesse Brandeburg <jbrandeb@kernel.org>, "Mitch
 Williams" <mitch.a.williams@intel.com>
Subject: RE: [PATCH iwl-net 2/5] i40e: clear ring channel pointers when
 macvlan setup fails
Thread-Topic: [PATCH iwl-net 2/5] i40e: clear ring channel pointers when
 macvlan setup fails
Thread-Index: AQHdkPikQRWOS2EFyUmWzt8ApPPFb7dnO29A
Date: Mon, 21 Dec 2026 09:36:13 +0000
Message-ID: <PH0PR11MB590281A7D997EA99465B1C84F0592@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261221030835.2626358-1-jameswidner2@gmail.com>
 <20261221030835.2626358-3-jameswidner2@gmail.com>
In-Reply-To: <20261221030835.2626358-3-jameswidner2@gmail.com>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|IA1PR11MB9496:EE_
x-ms-office365-filtering-correlation-id: 8e31e99b-9f5f-4582-ddca-08df5f45dac4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|261022105027099003|38070700021|10067099003;
x-microsoft-antispam-message-info: 1e2sINOU3HptEdLrQmxwh4FiJGFIWXlJAvKJ0aluCok77Oogh3q0t2sbkeZTlPvSdAhXDxRj9VKKn8VRAN7lbrJB9FU3OhVvkP3zwz3uZmBB2CaaJEh+IxLIJ/4MO0R+VASXGsQLrvRPAXR0vLfbH/Qd0ky8Bk0WAnA4mIoF5czDAlFSYoILbT94nWsd3bGC4cuox1zYCHFM6FEVyYOxVxTmz6XO4YvY9qoLVPlyynfZbGUTrNY1kBZAQSbh/u5+f4WvkNmqibBWTRODboWaOtowMSYxT+OCH4/qbKA6aHdtf1zQc2+ONMdmbsldW1C8s9j9GukK7EvCaBzA8+lktnl4grQDh9TrvLeqeKpBu7mK7NtX7Mda78VFcH+1I+s0akTyCzhuuDFgOpuYWd+OSsuI9bxhkOBIV+DWc/zY+/V4d67x5as7eoEDYBhJMnVeLFw4hNFuWLFdN/VMB7GQhUnzkPd0gN2ZMVbQT8F9yVSCKcZgcpF+Xg9sdIKnYWmEbRI6FI8Bi69WKMgY+tqbm6VZ+F278f6+XkwPZ57EvHNCIybf5e074YCHgVfv+pshwIxicmsehUsblhToWlIb0Ccu8QNlZcHGi9ZegQsHjcd0DQRs1PzWOyS5eZXPncpuxaQfu0iQPwvGXOnTtB1EGE3dgCuG4KcPzBNtdlAQXuJt7Vki+18LG+j7S4lTcaD6N0g8udQ2usRfQ9WPo+kCiiZSSqvYEEv2tXrCCARUohM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5902.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(261022105027099003)(38070700021)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?rylq8rQt+Gd8quaZVDLEtjISPi3PpM+CDnY7X4YRvknHOmrMyg6dlYpvGmxm?=
 =?us-ascii?Q?5ixWxnwLIYruxA5tJ4hAivOlk4tlzOsPx6eE/5yFUkFeXhG6XZw4qi/MdFQm?=
 =?us-ascii?Q?+Q6JHWXPrDuFVe2WDRy0GJmR5TtyZOSFOBZnDg25z/wMBvqB+X3cdiVNzARJ?=
 =?us-ascii?Q?r7iJoyrwCsQ7WeFUtYAiFPKuCy6t0ZfkCjgS99aNL3YuTRandHeGXRUCAQD8?=
 =?us-ascii?Q?tP4WCHbmXREVxA5Lwe7EFcQB5w43+jDJ+5iRp8VRyrabOKtDIHdnm9euueV0?=
 =?us-ascii?Q?jsQbWjqaMHVgwL6v2cdr3MdX/1QdvPIwRIDcDFuTPQcLblBMKj86wLgnWyV3?=
 =?us-ascii?Q?clDl/PrVPbpsSVKg+JRkCtmPqAgQjN2THxLTidukXiQD3m1lN973cj2XgKGI?=
 =?us-ascii?Q?PwWWI4agRbQQrK7Fg3SOb5A0iDpy5uwJUjMBuL6EEoNnlvlKcvkFKDgWCnUx?=
 =?us-ascii?Q?TyrJ5MYgqzECKOeMIpn2s+Fy4RMVqlTCduNJio5J45JiIUpKfbanbDDGGZ6X?=
 =?us-ascii?Q?bFvWEaVwKNq/rm+jwL4plSkvB1LTJtUrhVX/tqqCh3aW8+2hwRLnkypfEPMv?=
 =?us-ascii?Q?L34xKZAWMgbcK7Jv2Wt/RpyVaERty0rhNDN61BRfWVxWdxLJ/mxRtR+qBxAW?=
 =?us-ascii?Q?UqvxAhrJvQAWtjvGebdR+rYUTSq/rT298+NXQJ7xZMPVlCwRf5mVwsKy0kr2?=
 =?us-ascii?Q?GUEluQtRtO+dcqOVLpNOW30hy1fMZ704fK3kKA9eYCxg7C5GuMrFwtk9N40b?=
 =?us-ascii?Q?EsH0Ll2DoXYkZ/GTYJSUTg1EZJNmsBHas4p8WDfF8pqR6sZHyxSzYhCaHg+p?=
 =?us-ascii?Q?tAzPGwtgSNiQJ2k1Cdd54zG0MnwosYp1F/x7LjHdHE/hJWjgrIsRZ6ZeI9hF?=
 =?us-ascii?Q?xjVoMCtIorzQzGx15ArANFynf18X9/L6SoVcEc/PjdO+kLKHOnv6ZZlQorIY?=
 =?us-ascii?Q?kPH0nFiyW2nuaC1Q2i1Hn6ClolkWaSSI0N3Q2JAPvkajSphNz6cKQfzB5/FR?=
 =?us-ascii?Q?jsZG6jVvlcaQrpkvB1uPMWaBM8XEAPOajcVS7ulMqSKJK70dgeLMUpVR5lbU?=
 =?us-ascii?Q?eRzymUpoQTrMRwOXEWVs0gcgFSEqnvq7gY7IoY3s4LXjzPwygaQAdAN0VhBD?=
 =?us-ascii?Q?sSvYxQgm9ACBw+o1ZcIt54DTvQcHW6F/9Kidg6zm++PNWUq//UVdUzxZ9ApS?=
 =?us-ascii?Q?X0w8YkCqMJXjcjUkmzHZUP+AvcUjVqpMp9+Yds07Gpn1XhQc4i4zrLQG/+Xg?=
 =?us-ascii?Q?DyeMHMwtAIaIoN5lWtku0zLw8MJVaGD3MuKL72mc7ZIC3xjnFPhJJit19JCA?=
 =?us-ascii?Q?BCDBvuIoJnnFEK1shTGyWuwFPAhk9t/GSfLbU6AXLYyIM/WX3WX0qwEDIN8l?=
 =?us-ascii?Q?I+1gyWUDUi5b3XBiF+nuiI3KIHT2TEv8sk0pmuYKnIdZsZI6T0tRJSfZytBp?=
 =?us-ascii?Q?+R3vWgW78bjZ7A7oFJ/ubtL5Ue7RQuEs9A4i5ytZ71fcGbLHcEOJUHs1GT2+?=
 =?us-ascii?Q?5N/l30bZNP8MGZpyaOTJp3fyLorINbtRpszlIBP/FlBiEFXdD5Ze5PrDL0HJ?=
 =?us-ascii?Q?HUwiKAakeGgZmuLrsDeeywJ1J/GO2xaXesVyglHk0vVRresry+KWZSqbinmO?=
 =?us-ascii?Q?bdKWGY1ogGi2e6wrp67vXUMxUAgkHc9/mkHqmgzcog84/MXsphQzsdRkgf3b?=
 =?us-ascii?Q?uei8G8mJ3S+KhV8Ru3cHcharAhqtbeG6wt6H4ySiW5pd+vDHcBJcNd/qik6v?=
 =?us-ascii?Q?LekbotgrGg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: JkdlfQrkbFQXwfbp6K8bj5Q0WYR8LFiUM4sbeHqvy1yBDPkPfUbO24XuahjeUFhuoIWxzfXWM1gMRw+15j50DhdWlc0hdq0p+QiC6X+EgMckLkbNZnlH79lFEDxIw+M2X4eyBn71lWnMgE0rImtNzND0l/yaJm57sOZB+JJaODcPs4Jyiz78JPje+JYrg4YNwk/Fsm4j89wyAeeW+4m0KZHzSXUwmjzOPumqFbcgjPeqqO/exrrMx3LgiaIk71z8sK9CQ6sO33HwDfQTLP8kixMKKbT5X4+wb76tBOuiRWW5+cyZk7Ppkomx3TJt3vfc1rfMlywZaRFLSJaU1H1e/w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e31e99b-9f5f-4582-ddca-08df5f45dac4
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 09:36:13.7246 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2yeTrfW3xzSHukru49zdPqWos5S2hrJEpzVLBHvA5Te0VTyt9xeIS30QOPbESIoBVyXWM88aBFAjrPWY90/WUl1D1ycZ1zUYF7KwuhNn0dw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB9496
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



-----Original Message-----
From: James Widner <jameswidner2@gmail.com>=20
Sent: Monday, December 21, 2026 4:09 AM

>When the first macvlan with L2 forwarding offload is added,
>i40e_setup_macvlans() sets up a pool of channels and stores each one in
>the ->ch pointer of its Tx and Rx rings. If a later channel cannot be
>set up, i40e_free_macvlan_channels() frees every channel created so far
>but resets the ring pointers only for channels with a macvlan bound.
>None is bound yet, as i40e_fwd_add() binds one only after the setup
>succeeded, so all those rings keep a pointer to a freed channel.
>
>The next time one of these Tx rings is configured, for instance when the
>interface is brought up again, i40e_configure_tx_ring() reads the queue
>set handle, the channel type and, for a VMDQ2 channel, the VSI number
>from freed memory.
>
>Reset the ring pointers of every channel before it is freed.
>
>Tested on net with a KUnit run of i40e_setup_macvlans() in a QEMU guest
>with KASAN, the firmware replaced by a stub that fails the second
>channel: without this patch the rings of the first channel still point
>at it after it is freed, and KASAN reports a read through them by the
>test; with it they are cleared. The kernel's own read in
>i40e_configure_tx_ring() was not observed. Not tested on hardware.
>
>This finding was researched and validated with substantial assistance
>from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
>Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
>and take responsibility for it.
>
>Fixes: 1d8d80b4e4ff ("i40e: Add macvlan support on i40e")
>Cc: stable@vger.kernel.org
>Signed-off-by: James Widner <jameswidner2@gmail.com>

Were you able to get repro with real device?
