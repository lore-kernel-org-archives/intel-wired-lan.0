Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF04606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 04:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=zt+R8VWo;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P7r5Pdya
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 66834605D3;
	Tue, 22 Dec 2026 04:58:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NICMSP8pI1Om; Tue, 22 Dec 2026 04:58:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7E92E6073D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797915521;
	b=eQkTIpOf46IRXYQzYcBaiScN5W/PVw5I6Qnveo9n/s45S/KP2MytwsN83X23T3teq6oq
	 1ho9mi2BvdMTUAESndrAOizYEJojFGOwv8v+HxmhBYgsTia22uODAIkSLxt+x4UaBiFic
	 tnSYxsk2yChEBorv8zVUIUr5RGOCa675QhIXEhFzucENjGwTXrvt9fIJK3Ez/2ZQiqtrS
	 p9tEOHkWc7QJKu8AOBrpdPZW1lmyAy2Q3JFHCq4UVaN+2j+2AP0ArZ7jR9k9oGK4lozoq
	 I8KdtOqmDxw4DeTAgVFnxjLITI4SDIX0Y19bU0BBlN+ErpWLC/s9jf3zwLQeSN+W7ZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797915521;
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
	bh=m2OqfT2ZfGbeMB9YCZIEktGIbCO1Nh8fO2G6NbTuCEU=;
	b=BUSTSZFu7egaqroCP273eFaNAo4qzX6I5HeMe8hNNnLiJ/wcKazOCnUHCO2oEJnaL1pZ
	 CMTcKmmvkpAHbI/9aDUVDgAQJXzKl7a0hubwpBlmbUHJSspXesYNuzdby08YNG5k4Z2mP
	 IKJ09Gw+1HYdbiGV9sw4YdtPUDGbKJAXaT8yOX09KipP2Dg/pxWu7/v22WPV90q6ROJHr
	 tgcFx2FhlSyTeJB8NwPuPMJFlhi2jHBkfFoophDpWyn7xCbz90R0fDH53g7uaYFcJh+oO
	 RKsVmyTAO3JGaKFlxQWNnDM5iW7PX2BOeCEkVOzSl4io4Vj7+0IgmflXVIqBspc8z7w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P7r5Pdya;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797915521;
	bh=m2OqfT2ZfGbeMB9YCZIEktGIbCO1Nh8fO2G6NbTuCEU=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zt+R8VWoApHnLwxFA5yuYEKMD39UjoF5c5BnG3tMb9K1dK70tGV0AHY6VSn9OAg9s
	 ulRsoCzebAbkkQOwFCQU/DSMkJGn7cI9eZP8RmQxOk4qIHVfRoyVpoW15AYRM/7l/7
	 dsR5A1ixYfegtwxaFxXYvR9NpQiPdj9BZgKW9fYjBvEW48JknWMTxgCWQE4ZR+JYQv
	 iPjLi111ZRskN3E91y8s3A5SX9qLdh+lcUmUJdh9UeGC4lgc1d8OVcP/jXSdH0WGhT
	 037oBuTvbmDtu7BzbkBMz/uTxAKZ5D5D+aTUOzeGNxCN5hYTAxVPe+WsuXTWdKRB+v
	 DRbxT5VXaCbVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7E92E6073D;
	Tue, 22 Dec 2026 04:58:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B0F0330
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 04:58:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3C8DD6073D
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 04:58:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o_t3giXfGQep for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 04:58:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AC2B2605D3
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.10
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.10;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=P7r5Pdya
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AC2B2605D3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 04:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797915519; x=1829451519;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=m2OqfT2ZfGbeMB9YCZIEktGIbCO1Nh8fO2G6NbTuCEU=;
 b=P7r5PdyaKjJO47AYZUkt4YcYp1ON3Td6hS3kqabqRDisTV9ITNTuHS/w
 jEzIqbUnthKLY2VZHL8AeS60tPV+s5t2cgPC2hLJj/nNPbu8gJMctxYfl
 d2MxSnqXP5nrzW9cdRAksoPgJBbDbaTzB05KC1ck5VdJOgWylWpCIWGWW
 NQVPACBst3ZZm702eY1SJjSpkxyv7uO8W6TfKOyl9K28lKhvRz2Fzp0cL
 8YZV/byvOtqU3z6+MFfKSPLEagu158IV8f20DMISusL96ofRitz95zwId
 FlIsvsUZuZ69d6ZHAvvN3gnFUBpYLL59rfBoKQS3kJHpMASfykQHWX+ON w==;
X-CSE-ConnectionGUID: RTz5jL81Qma+d94aiA5EnQ==
X-CSE-MsgGUID: ewRtGL1xSyuQXP7udQb3YA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6977323"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6977323"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 20:58:32 -0800
X-CSE-ConnectionGUID: f6r1H5uyTGeeQUuAOGiSqg==
X-CSE-MsgGUID: KmewTAW8QC6u1rWgZgFjGQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19111126"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 20:58:31 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 20:58:30 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 20:58:30 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.27) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 20:58:29 -0800
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 04:58:27 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 04:58:27 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Brian Vazquez <brianvv@google.com>, Brian Vazquez
 <brianvv.kernel@gmail.com>, "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, 
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
CC: "Chittim, Madhu" <madhu.chittim@intel.com>, "Hay, Joshua A"
 <joshua.a.hay@intel.com>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, David Decotigny <decot@google.com>, Li Li
 <boolli@google.com>, "Tantilov, Emil S" <emil.s.tantilov@intel.com>
Subject: RE: [PATCH net v2] idpf: add read memory barrier when checking Tx
 completion descriptor
Thread-Topic: [PATCH net v2] idpf: add read memory barrier when checking Tx
 completion descriptor
Thread-Index: AQHdkYPqYam3vvLnb0KaLRSJY70fXbdofwnQ
Date: Tue, 22 Dec 2026 04:58:27 +0000
Message-ID: <CH3PR11MB566895C70A512592B2B157D36BE558A@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261221194522.946791-1-brianvv@google.com>
In-Reply-To: <20261221194522.946791-1-brianvv@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|LV2PR11MB868673:EE_
x-ms-office365-filtering-correlation-id: 9f5421d6-10db-4d5e-aa60-08df5fe83748
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|7416014|376014|23010399003|366016|38070700021|11063799006|56012099006|921020|22082099003|18002099003|10067099003|261009223027099003|261022075727099003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|261026140227099003;
x-microsoft-antispam-message-info: eBJMf72Vh04Uw4SM5hwnytrXuncfBBfmVaDfwOcfsKM/HFkrANWE6Zw2wTxe4PYKOb/YSA+oit6lV8ZtNJpvSPjPDs1e3lM/A3NfWtpoHQI1vmOvj/TrgOTZllFird46/wTtFduWUbiXOEmFgpvypO8LPfzqy18WVtMFeDg0O2ZuIsT4TiqzIIydBQojw1SrLRUdJwDwB7DJtqwheQab3TCcwRo/rSxPThfzC6oGnvWP61ANcyxeJLQgNZvjEBR4ZHhUgCwbG2G9zCrvy3ZL7AFZT9gWjp/YdTZG+Yg+5h2JfkohRYtxgy+ZgdHAZEFkIGUbZJ7/PhrbDUP/aBgKVhO5Uc3eW//ABtDA5cEBVP8tV73aljM0FHOK7TXxwVzeT++NgrvMP7FCpPO7cXwcUoYIzcDPNSlTNqeNXVu9ROhwgs6KI73hgQBynkV+4DY3c0oQcz9sNgi4JcERH5fhxPSyxSRstF/xKoG7X5XSYRxVuvs2vi7LuOKvqN2R8o6yalmNtDKvNqVshfXap+53NqEpVjEMtACUOsqfnuk8dixzOw8f1ch2U4+eJLcHjPP6s0HAPOgTIBG8h0y4IyKuzDwOUDyS2CfD6DhKZEjqdYe+KclxyYrPP6VtmvRn7qSTHf8+Fa8sIpksVoq+ff6QRU5AbucnVxO+3xoSZZrvoVbxX/g/BA1bEN8XO8td2D7i
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB566895.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(38070700021)(11063799006)(56012099006)(921020)(22082099003)(18002099003)(10067099003)(261009223027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?M08wUUZXSnAxdFl1SmE0RUZiZkhobEJGQnYyTlR4anJkQXRNMXZlVHppRGNn?=
 =?utf-8?B?R09oRitHWjZNZHZOeldzdnpvN3AxT3lELzljWWdOZ0t4OGlVSm04bTZ5TmFz?=
 =?utf-8?B?dlowaEtBUzUrTmRxZzlnSkNpRVNTaG5NMEhWRnhSTTdPQ0psWjRMaXZMVTNB?=
 =?utf-8?B?THVHcXFZcFlQRm5nczlORHZRZzJqeTRWUllISUtlSHJucnF2NkhzZUlvaHZ0?=
 =?utf-8?B?czE1UXIxR28zTTdocFZESGxNNlg0dzRtOE9KdFo4alVaMmRxbnRPbktYT2Zm?=
 =?utf-8?B?RVNORXg4S3o4akUxRGZLbWZOZ253M1Q4cUo4VS9vMkI2RGVLc2pYSkJtVUY4?=
 =?utf-8?B?eUEza2swVVZXU2p3alR2U0ZYV29YRUJENlJEcE1tUUx6bXlSUlFKeXNRaFE0?=
 =?utf-8?B?UEx2Yk1YRE1vU3JHUW5hL1lmazBrUTlrMDNJSjZqOWxnTEFxUXBBYUhVOFRM?=
 =?utf-8?B?YWQwTnhnMXpZd0tXaXdsSkJhUG42T2JBSnVkUmZkTytYZGd6U3ZEZkdVYTBj?=
 =?utf-8?B?Y1lEUktWVXhPWFdCRStXMTlPQnlwZ3lqczd3ME5OZkNyb3dGQzQvUThFV2ly?=
 =?utf-8?B?QTA1d3cyTmczdGM3cDA1NVFDUzhxVEY3WGZxdExtQ3ZmM3NrTzhGNWlHRWxX?=
 =?utf-8?B?N1FOU1E2WmpQWjJvcHovMWhxaVZrK2R6dUNpM1hjMWptdzFIekF4T1FZdU04?=
 =?utf-8?B?TXRoRjl4c0RlOTBFMFRZek9LbGJPRDNvOTBoUUJCa1E3RW1mTTdGUGdsYlZ6?=
 =?utf-8?B?RjA0U3p5QW8yY2s4Q1FPMGkrdVozNjUvMG1UM0c5Z1FsNko1UGZkejhSSERM?=
 =?utf-8?B?T0tONEpyYXdPS3Z2QjRJMk5lN3FBVWdPMkRIUDJ1SnE4Y2xudlhBRWc0MHpP?=
 =?utf-8?B?YUZCcEVwRUtMdkxjcVV1SHgwVUVvRXBsSTlKQUE4Y242MG15ZzN1VUN0bkRk?=
 =?utf-8?B?VC95Nlc1bjY1YjdrVWZGVXpxbWhtT2xzZXgra1MvMjF6MURUaW1uRkZPRklX?=
 =?utf-8?B?WjJ2ZXBWcHFXUHZ4VG9CVSt0Y3c4Tmw5UzRMbzNMZlJTUnRZL0ltL0ZTcFNq?=
 =?utf-8?B?SEFZYU5TeG9jNE5oN3NoTFIrdHJVUDcwOGpiMjNISmRLV1Z0OUxYTTVxMGxD?=
 =?utf-8?B?SjRMNGJMZ1RrMDV2bWRDU0o2QmtMR1BndWo4QTBaemJwcjhuamJlU1NsNk5K?=
 =?utf-8?B?bUdBanlMU0JzWnhESFlGZ1dhQVcrc216MTcxdHlqbTFYRG0waWhiUFZ6UGlE?=
 =?utf-8?B?WWM5SmkycUxMYUk2a01MaVhHZTBLRHVvRlJTRXJDaEdoeWl5dUZyYytRVGJY?=
 =?utf-8?B?b3hMOEFxaUZuMFpmYVRqUml3R1Bpalo2NkFmWlcvbitDTGd0MkozUHlUY01C?=
 =?utf-8?B?U3UxdzFiRlVLRVptL1hZbXI5QU0vYUllVVlhRGZ2cG95dVBmeWtQNWp0TVIr?=
 =?utf-8?B?aTlOU2I0MVluOVgzMVFnbzNkVHJKN2paVHlJSjdzd3MxTUNRTVlsdUdCSDRO?=
 =?utf-8?B?bVpRMHg2cElQbW1kMHVHZmF2NFhKbWhCOXd0TDZMOStjRjJycjEyc2dtbjhF?=
 =?utf-8?B?VDhwRWtDdmNkaVIzKzdEL0daS3NocE1HUm1hbWlMS01lSkhiSW4rMk5yODhX?=
 =?utf-8?B?UHdzTEN0eGM3YkxML2hROEk0amVwTTZiK1AyZHZvVU54U1QxUVpXZUpNcS9s?=
 =?utf-8?B?QXd1N0t0V2NJM1lUTmp4T2xPbTZyQjRtc2pGa1JLQ1JYd1ZEV0prVHB5MExW?=
 =?utf-8?B?ZjNtSDM1RTJEamNid2dXY1lLcnhiemt1TVBMTGphUTlZUlhUVWtic0hwVUt0?=
 =?utf-8?B?SDhhNEVMbjNCdC9MK2YwZWJ0djVLOXQ2Ty9HT284YXUwQXB5WmJpalkvWVdR?=
 =?utf-8?B?aTloemRZZHptVVlLREdoVENUYVVjMldET29YU2VWeEtWa3FiT1NmOGZrTmJl?=
 =?utf-8?B?NlcxSjF1RTEyZGVrbUpDZnJqN0tyeHJSU0pJeHhBSDAyTE5FVW5CWFNrTGk0?=
 =?utf-8?B?N2UydWY0VkxDQ3VHYUZCNWZlWTJ1YWx4U3ZjNnpaeVFwL1FCWmNSRmdCL0lm?=
 =?utf-8?B?YnhQYnc1c3I3dUtKYVNaNjJ2dy9TMXJjZEpmL2psRnJSRkFFUEJNS2pCQlN0?=
 =?utf-8?B?Zzl6WU5GMVlkUzJEM2VrWEIrM1Nad09PZWlyMFU3Ti85Vit2Z3JzMGt0VUh3?=
 =?utf-8?B?Vm13Y3hMalFNY1MwWWFJQVhjeUY3a3NZaDZ5ZHlEMWp3VTdQa0NPWnBEME1h?=
 =?utf-8?B?clBOcHk3cjdYZUs3blB6WDRNcFk3NE94alU2cjFiaFMxNkJ0OW9OVVJTQWV0?=
 =?utf-8?B?SENzUklGT09qVWg0cGVFZVhqNUVIc0dna0pPWFU3QldyQi9hUElhZVMyZ3hN?=
 =?utf-8?Q?d2oF41/NcYMGCt0M=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Gnu6tVkgHr8IWEwaGASbwps1teyyzZtjZPGLC/YmewRHmFqilFLsCL6a/wAfAXAkeK7d9gVjsQ+wbLWDW9IkBiX17UHpV2eQuoYitvCw4rosq4kbN+burNOw2NOgGQicom+46M96o0HM/TztHGCUmS0GuUqj9uuwSi0AaSYN88MWuVvLkYfJabt/7vgBref4gv5PDqBmmr1YLUuSLQEQd84chV6uGlGI94j/ayoJeQjmXM2YF6APaF8/SKOMC/loJTGP5LPAQpuyYR4BZvDuN7n/VVmgtmiw4uyHm5LSWYn3t+vkFpX10NmHpm6RBpLwOHXjEGSO6njacdp+BRndoQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f5421d6-10db-4d5e-aa60-08df5fe83748
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 04:58:27.4374 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gsjcSiq6Byc395x5jf0JZImum1pq4jAHMaefJ/pE4Wle/ktpn6HtVqbDCNIcCbFwDf+DCK2fr+scmMjPt3cwjv0zg0ZMSwgJVnq6MNZIkUQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB868673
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogQnJpYW4gVmF6cXVleiA8
YnJpYW52dkBnb29nbGUuY29tPg0KPiBTZW50OiBNb25kYXksIERlY2VtYmVyIDIxLCAyMDI2IDg6
NDUgUE0NCj4gVG86IEJyaWFuIFZhenF1ZXogPGJyaWFudnYua2VybmVsQGdtYWlsLmNvbT47IE5n
dXllbiwgQW50aG9ueSBMDQo+IDxhbnRob255Lmwubmd1eWVuQGludGVsLmNvbT47IEtpdHN6ZWws
IFByemVteXNsYXcNCj4gPHByemVteXNsYXcua2l0c3plbEBpbnRlbC5jb20+OyBBbmRyZXcgTHVu
biA8YW5kcmV3K25ldGRldkBsdW5uLmNoPjsNCj4gRGF2aWQgUy4gTWlsbGVyIDxkYXZlbUBkYXZl
bWxvZnQubmV0PjsgRXJpYyBEdW1hemV0DQo+IDxlZHVtYXpldEBrZXJuZWwub3JnPjsgSmFrdWIg
S2ljaW5za2kgPGt1YmFAa2VybmVsLm9yZz47IFBhb2xvIEFiZW5pDQo+IDxwYWJlbmlAcmVkaGF0
LmNvbT47IFdpbGxlbSBkZSBCcnVpam4gPHdpbGxlbWJAZ29vZ2xlLmNvbT47IGludGVsLXdpcmVk
LQ0KPiBsYW5AbGlzdHMub3N1b3NsLm9yZzsgbmV0ZGV2QHZnZXIua2VybmVsLm9yZw0KPiBDYzog
Q2hpdHRpbSwgTWFkaHUgPG1hZGh1LmNoaXR0aW1AaW50ZWwuY29tPjsgSGF5LCBKb3NodWEgQQ0K
PiA8am9zaHVhLmEuaGF5QGludGVsLmNvbT47IGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc7
IERhdmlkIERlY290aWdueQ0KPiA8ZGVjb3RAZ29vZ2xlLmNvbT47IExpIExpIDxib29sbGlAZ29v
Z2xlLmNvbT47IFRhbnRpbG92LCBFbWlsIFMNCj4gPGVtaWwucy50YW50aWxvdkBpbnRlbC5jb20+
OyBCcmlhbiBWYXpxdWV6IDxicmlhbnZ2QGdvb2dsZS5jb20+DQo+IFN1YmplY3Q6IFtQQVRDSCBu
ZXQgdjJdIGlkcGY6IGFkZCByZWFkIG1lbW9yeSBiYXJyaWVyIHdoZW4gY2hlY2tpbmcgVHgNCj4g
Y29tcGxldGlvbiBkZXNjcmlwdG9yDQo+IA0KPiBJbiBpZHBmX3R4X2NsZWFuX2NvbXBscSgpLCB0
aGUgZHJpdmVyIGNoZWNrcyB0aGUgZ2VuZXJhdGlvbiAoR0VOKSBiaXQgaW4NCj4gcWlkX2NvbXB0
eXBlX2dlbiB0byBkZXRlcm1pbmUgd2hldGhlciBoYXJkd2FyZSBoYXMgd3JpdHRlbiBiYWNrIHRo
ZSBUeA0KPiBjb21wbGV0aW9uIGRlc2NyaXB0b3IsIGFuZCB0aGVuIHJlYWRzIHRoZSByZW1haW5p
bmcgZmllbGRzIChxaWQsDQo+IGNvbXBsX3R5cGUsIGFuZCBxX2hlYWRfY29tcGxfdGFnKS4NCj4g
DQo+IFdpdGhvdXQgYSByZWFkIG1lbW9yeSBiYXJyaWVyIGJldHdlZW4gdGhlIEdFTiBiaXQgY2hl
Y2sgYW5kIHRoZQ0KPiBzdWJzZXF1ZW50IGRlc2NyaXB0b3IgcmVhZHMsIHdlYWtseS1vcmRlcmVk
IGFyY2hpdGVjdHVyZXMgY2FuIHJlb3JkZXINCj4gbG9hZHMgc3VjaCBhcyBxX2hlYWQgb3IgY29t
cGxfdGFnIGFoZWFkIG9mIHRoZSBHRU4gYml0IGNoZWNrIGFuZCBvYnNlcnZlDQo+IHN0YWxlIHZh
bHVlcyBmcm9tIGEgcHJldmlvdXMgcmluZyB3cmFwLg0KPiANCj4gQWRkIGRtYV9ybWIoKSBhZnRl
ciB0aGUgR0VOIGJpdCBjaGVjaywgbWF0Y2hpbmcgdGhlIFJ4IGNvbXBsZXRpb24gcGF0aHMuDQo+
IA0KPiBGb3VuZCBieSBtYW51YWwgY29kZSBpbnNwZWN0aW9uIHdoaWxlIGRlYnVnZ2luZyBhbiB1
bnJlbGF0ZWQgaXNzdWUuIEl0DQo+IGhhcyBub3QgYmVlbiBvYnNlcnZlZCBpbiBwcmFjdGljZSBh
bmQgaXMgaGFyZCB0byByZXByb2R1Y2UsIGJ1dCBpdCBpcw0KPiBwb3NzaWJsZSBvbiB3ZWFrbHkt
b3JkZXJlZCBwbGF0Zm9ybXMuIEJ1aWx0IGFuZCBib290ZWQgb24gSW50ZWwgSVBVDQo+IEUyMTAw
ICg4MDg2OjE0NTIpLg0KPiANCj4gRml4ZXM6IGMyZDU0OGNhZDE1MCAoImlkcGY6IGFkZCBUWCBz
cGxpdHEgbmFwaSBwb2xsIHN1cHBvcnQiKQ0KPiBSZXZpZXdlZC1ieTogRW1pbCBUYW50aWxvdiA8
ZW1pbC5zLnRhbnRpbG92QGludGVsLmNvbT4NCj4gQWNrZWQtYnk6IFRvbnkgTmd1eWVuIDxhbnRo
b255Lmwubmd1eWVuQGludGVsLmNvbT4NCj4gU2lnbmVkLW9mZi1ieTogQnJpYW4gVmF6cXVleiA8
YnJpYW52dkBnb29nbGUuY29tPg0KPiAtLS0NCj4gdjI6IHJldGFyZ2V0IHRvIG5ldCAod2FzIGl3
bC1uZXQpOyBhZGQgaG93IGl0IHdhcyBmb3VuZCBhbmQgdGVzdCBIVyB0bw0KPiB0aGUNCj4gICAg
IGNvbW1pdCBtZXNzYWdlIChuZXRkZXYgYm90KTsgY29sbGVjdCBSZXZpZXdlZC1ieS9BY2tlZC1i
eS4gTm8gY29kZQ0KPiBjaGFuZ2UuDQo+IHYxOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9pbnRl
bC13aXJlZC1sYW4vMjAyNjEyMDkxNjQ5NTUuNTQwMTc0LTEtDQo+IGJyaWFudnZAZ29vZ2xlLmNv
bS8NCj4gDQo+ICBkcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZHBmL2lkcGZfdHhyeC5jIHwg
MyArKysNCj4gIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykNCj4gDQo+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pZHBmL2lkcGZfdHhyeC5jDQo+IGIvZHJp
dmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWRwZi9pZHBmX3R4cnguYw0KPiBpbmRleCBhYWEzZWQz
Yjc0NGIuLjVkNDNjNjhlODY2YiAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9uZXQvZXRoZXJuZXQv
aW50ZWwvaWRwZi9pZHBmX3R4cnguYw0KPiArKysgYi9kcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRl
bC9pZHBmL2lkcGZfdHhyeC5jDQo+IEBAIC0yMjQ3LDYgKzIyNDcsOSBAQCBzdGF0aWMgYm9vbCBp
ZHBmX3R4X2NsZWFuX2NvbXBscShzdHJ1Y3QNCj4gaWRwZl9jb21wbF9xdWV1ZSAqY29tcGxxLCBp
bnQgYnVkZ2V0LA0KPiAgCQlpZiAoaWRwZl9xdWV1ZV9oYXMoR0VOX0NISywgY29tcGxxKSAhPSBn
ZW4pDQo+ICAJCQlicmVhazsNCj4gDQo+ICsJCS8qIEVuc3VyZSBubyBvdGhlciBmaWVsZHMgYXJl
IHJlYWQgdW50aWwgR0VOIGJpdCBpcw0KPiBjaGVja2VkICovDQo+ICsJCWRtYV9ybWIoKTsNCj4g
Kw0KPiAgCQkvKiBGaW5kIG5lY2Vzc2FyeSBpbmZvIG9mIFRYIHF1ZXVlIHRvIGNsZWFuIGJ1ZmZl
cnMgKi8NCj4gIAkJcmVsX3R4X3FpZCA9IGxlMTZfZ2V0X2JpdHModHhfZGVzYy0NCj4gPmNvbW1v
bi5xaWRfY29tcHR5cGVfZ2VuLA0KPiAgCQkJCQkgICBJRFBGX1RYRF9DT01QTFFfUUlEX00pOw0K
PiAtLQ0KPiAyLjk4LjAucmMyLjMwNy5nMjQ0YjU2ZGJhOC1nb29nDQoNClJldmlld2VkLWJ5OiBB
bGVrc2FuZHIgTG9rdGlvbm92IDxhbGVrc2FuZHIubG9rdGlvbm92QGludGVsLmNvbT4NCg==
