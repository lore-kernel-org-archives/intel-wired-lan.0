Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF1E606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 13:37:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=sG3eK8Tq;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S1aLw62c
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4137F40611;
	Wed,  2 Dec 2026 13:37:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qi6sKCytYR5S; Wed,  2 Dec 2026 13:37:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9044940640
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218655;
	b=WGWA6HOky7X6asRBJsmdFVutM0DZjTJndu1pQMsosmDXvNV0o1Pmbw3/DAR1sT1VDwCW
	 BaPTTyTii5QZAgSB+jdD7LnK4rc1ZI0SpgMjqnX88rWH5kOIqeZyf+FrxwmpsFwWB6IeM
	 /ljUrqML1NEM+O2ixLIzfgkTZlT4UvuY9Sa2xoizzMebfKL8X2QIJbPNDR7PX/8zRrafk
	 vfD0/zGgzfTWLXJcEksi3Lv6rW8JPb1u99mEY/idSDy3MDB/DwAu6Ki/GldXP05IG0PCw
	 y2zgJ6pDj0f6oDAPCQMrdUgPbDhX4WRSZfIC5Ak8eR+3Ma1BlKki7vYDB8vzUK3cfVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218655;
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
	bh=0Zt81sP4GrwIz8w1CsVxiaIEezngUZ5HpSUq7I5kuv0=;
	b=H1C6o6DriMYy28rWDcVrGGUeeR8GxM6vg9QipDTW22MNG5S2KUuf/6rmwu9VsCcD3L3F
	 hNoi54ZFqvfaPYoZaLdPyUZRiUGLn/6vlGNnF4wtXeKK5Wc1ISJawqAormzNb04CsJSEY
	 wVvEFNBBDL4B1y8hC9BcnVDpfRpNNdY8AKGArMuLuEpuGKl9+YCncE0GrP9yDTkwTDb4O
	 0qds/EIlt5EeRa84osX7/5QQ6IDi0yBAhfqn2YL+K7yHxTR323OmCzkot6IKjloucwcWD
	 aByVPSyyEEqOnCWy1NxmfNUBKGQyTRZ9XNtUyVGa+mhKofgaSoHbcNRVWn7NGYBID7Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S1aLw62c;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796218655;
	bh=0Zt81sP4GrwIz8w1CsVxiaIEezngUZ5HpSUq7I5kuv0=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sG3eK8TqPRdP52TzjKnwZ9kaEpJlFaADYw1hd+7YCzxoXl6hmHlp1T+Z5MlxKt/h1
	 rneIO7fcm+K/UmJomxORBmTEuLT6UilEhRFclv6ipITcSQ3+p8tG44+0nXZp2wdfY+
	 tnCZtCyLuymJ7+vDQ9q2RZriBsnvke7yJaTbFllWj52o/uECx9rDMtN4DYN91YnK0x
	 01JUr8G7XqqLdqeXxophNVnNI/4YMlrH3KaSP6LKB+vn/zZqxuhQW4KJ8I9s4ghFfI
	 74y4umhpRUdFbUce/EVB6LwNCvyxBHlHLhevrvrwWyG3H38MBnD/4ggTUnn5Db3/uX
	 TySiXFp1sh0NA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9044940640;
	Wed,  2 Dec 2026 13:37:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BCC9F2BD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 13:37:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BA0F5408C3
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 13:37:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mmhZNPKM1061 for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 13:37:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F242C40640
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.14;
 helo=mgamail.intel.com; envelope-from=rafal.romanowski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=S1aLw62c
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F242C40640
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 13:37:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796218651; x=1827754651;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=0Zt81sP4GrwIz8w1CsVxiaIEezngUZ5HpSUq7I5kuv0=;
 b=S1aLw62ctbLvmbSZLl81jcZCOQl2sFb8Qj8YP/Kr0Cg7phrAqB4DaKTi
 IAAKJZF6ZYwN7v/oZc1MAVRAqjIOaDR6toytvgh56CkMyCfAdeAZjGF9+
 dcZLsOl0yxe6D4M5pQd/uSn2kYZMBXXUoP0Fo2T1bluxW9IeRvEfoU2lx
 N5DymKHsr9MDXpsuJc9RZaB46umPTCulW7Q5Dve5Egry4JSQbq/h5tR3i
 QWdpNHUUbYl4R5i/eSTtOUugwJIA0zwYN2JKhF9jJ6mDVAVN0OmnumyTK
 Ic9j8Mwv7mS1j/oGg0EBoL2spRhMFx2rlPhDq3mIxvp08GkNpjDe/yb7X g==;
X-CSE-ConnectionGUID: U6h5T9AWStK7PpQ5Y9TB5w==
X-CSE-MsgGUID: m0/5aOQuSjKBhXTC9SU0yg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5107290"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5107290"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:37:31 -0800
X-CSE-ConnectionGUID: aBH+6LZjRE2GNb8wuQR4iQ==
X-CSE-MsgGUID: kcOWw6OUT3+KzzNrO5Umtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13622357"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:37:31 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 05:37:30 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 05:37:30 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.53) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 05:37:29 -0800
Received: from IA3PR11MB8985.namprd11.prod.outlook.com (2603:10b6:208:575::17)
 by PH0PR11MB4901.namprd11.prod.outlook.com (2603:10b6:510:3a::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 13:37:25 +0000
Received: from IA3PR11MB8985.namprd11.prod.outlook.com
 ([fe80::355c:96ca:a45:dd5d]) by IA3PR11MB8985.namprd11.prod.outlook.com
 ([fe80::355c:96ca:a45:dd5d%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 13:37:24 +0000
From: "Romanowski, Rafal" <rafal.romanowski@intel.com>
To: "Keller, Jacob E" <jacob.e.keller@intel.com>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, Magnus Karlsson <magnus.karlsson@gmail.com>
CC: Eric Dumazet <edumazet@kernel.org>, "Karlsson, Magnus"
 <magnus.karlsson@intel.com>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "andrew+netdev@lunn.ch"
 <andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>,
 "kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>
Subject: RE: [PATCH iwl-net 2/2] iavf: fix USO for 32-bit systems
Thread-Topic: [PATCH iwl-net 2/2] iavf: fix USO for 32-bit systems
Thread-Index: AQHdZgzYMh19Sb/+pEKq01PpqOZzg7cRVYSAgAADcoCAAAUvAIAAAEoAgA1CXwCAK1eHkA==
Date: Wed, 2 Dec 2026 13:37:24 +0000
Message-ID: <IA3PR11MB89858E35B0A17F28D6AB20328F4C2@IA3PR11MB8985.namprd11.prod.outlook.com>
References: <20261027121442.907414-1-magnus.karlsson@intel.com>
 <20261027121442.907414-3-magnus.karlsson@intel.com>
 <CAL4WiiqJ8K5wXutDRk_XR8KfpWMxhYF_K1eNUVqq7HuyahO87A@mail.gmail.com>
 <CAJ8uoz2J5EbN++dts69BVJoAW8+T3bEtgHC-t3EtVtURQH-QWg@mail.gmail.com>
 <auCjwM+9Y0v+kg6v@boxer> <auCj/vK5BjeRbJw1@boxer>
 <c4535137-2af2-43ad-95c3-21ed7740bc28@intel.com>
In-Reply-To: <c4535137-2af2-43ad-95c3-21ed7740bc28@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB8985:EE_|PH0PR11MB4901:EE_
x-ms-office365-filtering-correlation-id: 209bb157-311a-4c53-11a0-08df50796617
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022115727099003|261022075727099003|38070700021;
x-microsoft-antispam-message-info: JTh8hgSGpeTU5yt+GGDqTgcXeYwy5Br6YuE//j7XLWMsdh3Yn2ttBHNiGVJNdbBhoKr4frxyXvLedeFFmPC3is6Cdv7avWF8jmWurUBmEcw4k6reJjahiEb+i9AknGI6QIHIaqWLjtL/JQTqK/afiHKHjKPLKBRgYmUBOfmeHaKhu0cLHMBuRnbTgYs2HTGvPuqFaIewXr1QJls4oCtUHN/VZDDwZIYAXdQ4WWX7BHaTq6/1zfjtJZRNjNZJmPxTF4v10a9j5MqXEP9UAmIRNyU7JbPcUNbiyAd1ALYVfWz8X5WKiqchRZa0xRXKejuT1t5n+apdDpbhZ6et4KX+BKuDzOZzWqFe7A82i1vTJ+JS1kaqdaANm9kbdpxCLqOPZftvojXmozuGbJJcohzKON6sEvZRjxC4AI8bNlnLkHdLw5Gy4wFYiSVXJhjE15AQdzxDfrEg+0PX7xzdFPHeNXRgkX5mr5TrQuR03+QOYG0F7++BCBFLgIqCZRBn0O2VkH47YcgeX2lTB2wWpHjgV5cOU0LVMxiuAmbL8R2dxDagvBo7hbUZ2159tSXmd4b8ws4FtWr/lzC1Glc8HN9yseUBxSgYVYMoWDNG9QRxkjWhLXadxgOGhgI7Qakfj2vwTrueq+vBdO4uHIo8v6bY5AqAzwxTZHdF9EiGXgmmzsc/BEs4csM+cQGOrlusMjLx8JObByHzZsjdOhoRrl7w6KhBuDmn0yaxStmDKZr1Y44=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB8985.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022115727099003)(261022075727099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OGJKeWdqK3d2UE5ieDlQV1FUREM4NWZGbXpGOXBoY08rS3YvY3lFOTVlM1dj?=
 =?utf-8?B?T0JXRit3TnkxdG1NMnVJWEJsVWVpK0ZzK2t4enluR3ljZEwrMzdMMVIwaS9u?=
 =?utf-8?B?UzNNeHQxbmF3SlNEcDVuTVVkTlFpcU5ibnprcUhBbDRVRG9LT2RMRmY2VTFG?=
 =?utf-8?B?WVhKRzRIdVJkb2NZRkFaY0lWeDBJamc5K3JlcERCRURjaUsrVFpISXFGN1Bp?=
 =?utf-8?B?V2x0SXUycWM0cFVKQ2RsTTIvdjdIL2s5enZ6MlQ5TVViNy8yZnZBejdHNFJk?=
 =?utf-8?B?SS9VWTNWbFVQc3I5cldOUHlsWG9DWW1rdDlWVmdETUk0QlJKQ3RLOG1ndWlE?=
 =?utf-8?B?QmVIWTlCZWVBNU9meXF2c0dEVGtLM2NOQzBxcXdXQWJIaUJ5NURDNllLa2dT?=
 =?utf-8?B?bE5ma3BZYjZhWFlDR242SmR0a1ZrTXlUV3VuY0QzOEpKUThRbmhCakN6UFQv?=
 =?utf-8?B?azRTQ1lhd0E3VXowNlVoMGVFOWlkaGppVzZwNWpic1dZQjR6RW1hUUpvVVgr?=
 =?utf-8?B?RjF2aUhLTmZFYnUzdUxZWVJpVlRKWEhlaVpHYlFwWENVVHVMNEovaGNkQmtY?=
 =?utf-8?B?c21lNTlCTjFiWHJUUFZUdGlBRU41aUFLTUdmdlBrMDdxQzBxWk5MNU12WTVI?=
 =?utf-8?B?cUphbmprMThhaGt3UkpQZHRTSTc4WE9hcWI2U2R2WFN3RitEV2lFM3A4VG13?=
 =?utf-8?B?Y3FSK2NwY0xTa1hmNzlSL2d2UmFIbzJzSG5FTWZjZFd6UmxCMFVydVhxYlRy?=
 =?utf-8?B?MERvZ0VVeWZ4NGIwTVRpKzk0SXJERk12YWlodDJWNUVlWDUyalkvQlhBR0ZL?=
 =?utf-8?B?MjFxSFh5UW9WelhDN2tSbXY0YzlhVVFqYkpEb1RDYkRwTkJ5UFpic0V6RXZq?=
 =?utf-8?B?UjBLeSt3M3czVXBaeGNVNFM0cGRkTXByOGdoODc1L2F3M2xaUnhkMnZBWXE5?=
 =?utf-8?B?amJyMVhQQ3VQNUc2QWdiTTVWbFBVTUVrV2lsNTg4ZzlsSXI5NngyQm9pWWZC?=
 =?utf-8?B?Y2lac0ZmNzd4eUFLQTVVOGNpVkgydUlza3ZWVy9DTXFIdGx5MVYzN2wyWE9L?=
 =?utf-8?B?MmtvbWFGdUE5dGJ0OHhBMHk4KzE2ZXp3YlYzbEl6YndvZmZ5MEZkQmNJdHV3?=
 =?utf-8?B?ejVCZkZ0V29MRnpuV0pDeVpzNmJDVWNPbDB0TnFYaE1lRFc0T0VGR1pEVUVl?=
 =?utf-8?B?YkxXQ0FJYk1KYnBLSXdjY2lVY210SExmU2d6Y3pzUUxyeWRQMnlmdWFRaEVz?=
 =?utf-8?B?UVEwdGgwWi9GWjJ3SDczM1I2cHZZdkJZT0d5bXlLejMybEU1eGg5bXNmZ2NN?=
 =?utf-8?B?N1RUaGxjWnAyVHlobW9INC9yamNTalFyeUxGbGlYaFlXY1RCMkVtOHBSYk9n?=
 =?utf-8?B?U1VYRDZFM1A5V2loWmhxUFUvZ001bmJYRWdvdWphbnlzaXlleUVJL1lQeVVP?=
 =?utf-8?B?MlFwcWlIMmpyZlZxVVVOeDdjaDB0VUNhZjlXTTJBMUJoZy9wWmNPNGpPZVQ0?=
 =?utf-8?B?WklGVG9zcVVuRVNTTG1OM1czUlZqTEwwd1FUUkw0RE91UnNuYWN2ZStEUkVO?=
 =?utf-8?B?S3pieEcrWStSWENlNXcxVmR2RTFSMXNFOG9WRm1CSXNxSFluZmhlaXNGUFFr?=
 =?utf-8?B?K1NxOWp0NVlXVU9tQ3dHbVFMUmlob0tBR2ZjYllFWjJXR0RXVmlwSER3QmMz?=
 =?utf-8?B?cTFPeDYrMFBzaFpnM0EzbUR2MzhBWG9kU3IvQ1pFS2MyTjdsc0hsSlJoSUlD?=
 =?utf-8?B?WTdUbjdCcElzbEE1a2p5TDFzQUF0aCtBSGR3SWhIL1IxQ2YzVzhsOTRtQmdP?=
 =?utf-8?B?QmRBdkFUY2s3RkJvUGVwc2pEOFZrVy9sUDRtWXA5eTNuMHBqUzBKcnVJbEpw?=
 =?utf-8?B?YWh6Umt6VTF4eld4Sy9GUlE3djN4QWNQQ01lSHZVdXZXUkQ3VXFEb1pKcStH?=
 =?utf-8?B?eHpZZWw3OEEwY3hZWU10OGJCWkRabis4eG9aUHNtZDFlcDQ4V3VTSlBWemlW?=
 =?utf-8?B?ZWRQUDRWQStrSEdpdWpwdzJXekxpUHdOY2l6K2FHWCtwWnRBV1BIRTRoTWlw?=
 =?utf-8?B?V2JiZGUxRkFvdVBLVUIweE1EQ0FONVFNWkN4ak9nMEJOL251ZTF1Y2JEQmdl?=
 =?utf-8?B?K05RSCs0ZmJRRWhCdWxaTE1sd0hna2phMjNYMFVkTzNkYTZCN2hlNmZwcG9J?=
 =?utf-8?B?Y0JhTU4vN1FJZXdDck1HNi85c25VemFOa294eVhXUENvYUI2T1lrMGYxc3c2?=
 =?utf-8?B?TE5JSDA0RVJWL3NHT29XaHlaSDRGWWR3VUpyMVZaRmZTWHEraDhZOFg4OFQ2?=
 =?utf-8?B?VFQvMGw5Ukt1azBucmVGYlNQd0pXbk1GQjBtMXJlTzVmU0NaMXZIQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Ek5C/EjWKjIGaz8MIimHy4NkZ5bbsWc8rDJV4Cj8mCwzTFy4d98jdgsSBz6+fGCuAutSIm+AmxJBULweCt9qIl/In1V0QTDqY0wkHRx1fvUoEy3hOEicHzjeMK2+guebl+BQWIAGoVtickEbNzWMry45Tbz08dWJcuQBPfVh8VJtulofqqtiTCcnwHlk7Eo8nBAOETyuKPjPctTqjd8YRc/gijW7UCmVoitQeSXZoCKlgxpdZIw4WvYnc1IyDHUauhV+f5lnaA2OhlFB6weMr1sgu2ysaZNDltwox1nGm4H6newHtd8UolrqE1QFWrpNtqpM77dPP+imCtOE9Cd/RQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB8985.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 209bb157-311a-4c53-11a0-08df50796617
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 13:37:24.3704 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3tp55xy7L4sqr9yLZh5MvX+9dgT497Mc8l/anKi0D4nzAXR9Ae04QlBaVkrDN6AWk8/MRTK9a7n7qlVPgyNt+x89uH26mJIdYUFZ8WZkhck=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB4901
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBKYWNvYiBLZWxsZXIgPGphY29i
LmUua2VsbGVyQGludGVsLmNvbT4NCj4gU2VudDogVGh1cnNkYXksIE5vdmVtYmVyIDUsIDIwMjYg
MTI6NDUgQU0NCj4gVG86IEZpamFsa293c2tpLCBNYWNpZWogPG1hY2llai5maWphbGtvd3NraUBp
bnRlbC5jb20+OyBNYWdudXMgS2FybHNzb24NCj4gPG1hZ251cy5rYXJsc3NvbkBnbWFpbC5jb20+
DQo+IENjOiBFcmljIER1bWF6ZXQgPGVkdW1hemV0QGtlcm5lbC5vcmc+OyBLYXJsc3NvbiwgTWFn
bnVzDQo+IDxtYWdudXMua2FybHNzb25AaW50ZWwuY29tPjsgaW50ZWwtd2lyZWQtbGFuQGxpc3Rz
Lm9zdW9zbC5vcmc7IE5ndXllbiwNCj4gQW50aG9ueSBMIDxhbnRob255Lmwubmd1eWVuQGludGVs
LmNvbT47IG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc7IEtpdHN6ZWwsDQo+IFByemVteXNsYXcgPHBy
emVteXNsYXcua2l0c3plbEBpbnRlbC5jb20+OyBhbmRyZXcrbmV0ZGV2QGx1bm4uY2g7DQo+IGRh
dmVtQGRhdmVtbG9mdC5uZXQ7IGt1YmFAa2VybmVsLm9yZzsgcGFiZW5pQHJlZGhhdC5jb20NCj4g
U3ViamVjdDogUmU6IFtQQVRDSCBpd2wtbmV0IDIvMl0gaWF2ZjogZml4IFVTTyBmb3IgMzItYml0
IHN5c3RlbXMNCj4gDQo+IE9uIDEwLzI3LzIwMjYgNjoxNSBBTSwgTWFjaWVqIEZpamFsa293c2tp
IHdyb3RlOg0KPiA+IE9uIFR1ZSwgT2N0IDI3LCAyMDI2IGF0IDAyOjE0OjQwUE0gKzAxMDAsIE1h
Y2llaiBGaWphbGtvd3NraSB3cm90ZToNCj4gPj4gT24gVHVlLCBPY3QgMjcsIDIwMjYgYXQgMDI6
NTY6MDdQTSArMDIwMCwgTWFnbnVzIEthcmxzc29uIHdyb3RlOg0KPiA+Pj4gT24gVHVlLCAyNyBP
Y3QgMjAyNiBhdCAxNDo0MywgRXJpYyBEdW1hemV0IDxlZHVtYXpldEBrZXJuZWwub3JnPiB3cm90
ZToNCj4gPj4+Pg0KPiA+Pj4+IExlIG1hci4gMjcgb2N0LiAyMDI2IMOgIDEzOjE1LCBNYWdudXMg
S2FybHNzb24NCj4gPj4+PiA8bWFnbnVzLmthcmxzc29uQGludGVsLmNvbT4gYSDDqWNyaXQgOg0K
PiA+Pj4+Pg0KPiA+Pj4+PiBUaGF0IFVTTyB3b3JrcyBmb3IgNjQtYml0IHN5c3RlbXMgaXMganVz
dCBwdXJlIGx1Y2suIEN1cnJlbnRseSwNCj4gPj4+Pj4gdGhlIGNvbXB1dGF0aW9uIG9mIHRoZSBV
RFAgc2VnbWVudGF0aW9uIGhlYWRlciBpcyBwZXJmb3JtZWQgdXNpbmcNCj4gPj4+Pj4gc2l6ZW9m
KCkgYSBwb2ludGVyIGluc3RlYWQgb2YgdGhlIHNpemVvZigpIHRoZSBVRFAgaGVhZGVyIHRoYXQg
dGhlDQo+ID4+Pj4+IHBvaW50ZXIgcG9pbnRzIHRvLiBTaW5jZSB0aGUgVURQIGhlYWRlciBoYXBw
ZW5zIHRvIGJlIDggYnl0ZXMgbG9uZw0KPiA+Pj4+PiBhbmQgYSBwb2ludGVyIGlzIDggYnl0ZXMg
bG9uZyBvbiBhIDY0LWJpdCBzeXN0ZW0sIHRoaXMgd29ya3Mgb24NCj4gPj4+Pj4gYWxsIHRob3Nl
IHN5c3RlbXMuIEJ1dCBubyBzdWNoIGx1Y2sgZm9yIGFueW9uZSB1c2luZyBhIDMyLWJpdA0KPiA+
Pj4+PiBzeXN0ZW0gYXMgOCBieXRlcyAhPSA0IGJ5dGVzLiBTbyBmaXggdGhpcyBieSB1c2luZyBz
aXplb2YoKSB0aGUNCj4gPj4+Pj4gVURQIGhlYWRlciB0aGF0IHRoZSBwb2ludGVyIHBvaW50cyB0
byBpbnN0ZWFkLg0KPiA+Pj4+Pg0KPiA+Pj4+PiBUaGlzIHdhcyBmb3VuZCBieSBhbiBMTE0gd2hp
bGUgaW1wbGVtZW50aW5nIHNvbWV0aGluZyBlbHNlIHRoYXQgdXNlZA0KPiBVU08uDQo+ID4+Pj4+
DQo+ID4+Pj4+IEZpeGVzOiBjOTFhNGY5ZmViNjdhMTk5YzIgKCJhZGQgc3VwcG9ydCBmb3IgVURQ
IFNlZ21lbnRhdGlvbg0KPiA+Pj4+PiBPZmZsb2FkIikNCj4gPj4+Pg0KPiA+Pj4+IE1pc3Npbmcg
cHJlZml4PyBUaGlzIHdhcyByZWFsbHk6DQo+ID4+Pj4NCj4gPj4+PiBGaXhlczogYzkxYTRmOWZl
YjY3ICgiaWF2ZjogYWRkIHN1cHBvcnQgZm9yIFVEUCBTZWdtZW50YXRpb24NCj4gPj4+PiBPZmZs
b2FkIikNCj4gPj4+DQo+ID4+PiBZb3UgYXJlIGNvcnJlY3Qgb24gYm90aCBhY2NvdW50cy9wYXRj
aGVzLiBEbyBub3Qga25vdyB3aHkgSSBtaXNzZWQgdGhpcywNCj4gc29ycnkuDQo+ID4+Pg0KPiA+
Pj4gRG8geW91IHdhbnQgYSB2MiB3aXRoIHRoaXMgYWRkZWQ/DQo+ID4+DQo+ID4+IEN1cnJlbnQg
cG9saWN5IGlzIHRoYXQgeW91IG5lZWQgdG8gd2FpdCAyNGggd2l0aCBwb3N0aW5nIG5leHQgcmV2
aXNpb25zLg0KPiA+PiBFcmljIG1hcmtlZCBpdCBhcyAnY2hhbmdlcyByZXF1ZXN0ZWQnIHNvIHll
cywgeW91IG5lZWQgYSB2Mi4NCj4gPj4NCj4gPj4gWW91IGNhbiBhZGQgbXkgcmV2aWV3IHRhZyBh
cyB3ZWxsLCB0aGFua3MgZm9yIGF1ZGl0aW5nIGludGVsIGRyaXZlcnMNCj4gPj4gYWdhaW5zdCB0
aGlzIGJ1Zy4NCj4gPg0KPiA+IEFsc28gSSBiZWxpZXZlIGN1cnJlbnRseSB3ZSBzaG91bGQgbm90
IENDIG5ldGRldiBvbiBpd2wgc3VibWlzc2lvbnMuDQo+ID4gUHJ6ZW1laywgVG9ueSwgY29ycmVj
dCBtZSBpZiBJJ20gd3JvbmcuDQo+ID4NCj4gWWVzLiBXZSBoaXN0b3JpY2FsbHkgd2VyZSBjcm9z
cy1wb3N0aW5nIEludGVsIFdpcmVkIExBTiB0byBuZXRkZXYsIGJ1dCBhcyBvZg0KPiByZWNlbnRs
eSB3ZSBhZ3JlZWQgd2l0aCBKYWt1YiB0byBzdG9wIGRvaW5nIHRoYXQgc2luY2UgdGhlIGxpc3Qg
d2FzIGJlaW5nDQo+IG92ZXJsb2FkZWQsIGFuZCBpdCB3YXNuJ3QgcHJvbW90aW5nIHJldmlldyBm
cm9tIGZvbGtzIG91dHNpZGUgSW50ZWwgYW55d2F5cy4NCj4gDQo+IFBsZWFzZSBzdWJtaXQgYSB2
MiB3aXRoIHRoZXNlIGZpeGVzIHRvIHRoZSBJbnRlbCBXaXJlZCBMQU4gbGlzdC4gTm8gbmVlZCB0
byBpbmNsdWRlDQo+IG5ldGRldi4NCg0KDQpUZXN0ZWQtYnk6IFJhZmFsIFJvbWFub3dza2kgPHJh
ZmFsLnJvbWFub3dza2lAaW50ZWwuY29tPg0KDQo=
