Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2F4606A68D
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 14:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mP54vpHJ;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dADNOev0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E773340EA2;
	Fri,  4 Dec 2026 14:56:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t0cBLv07XohL; Fri,  4 Dec 2026 14:56:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 27AA640DDE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796396196;
	b=dhQERTRtWUZNG+gplE3bZzqFJUxRvpLkopcXBnaOFLynnvckLteXqbcSYap8u1XTtq2u
	 ICcEYoV3pF5VMf+eGTm/+NxTm0F7wzA8R61a8j6ARbzqBqBKz+/1lbKTyWA9KlhfE2/4m
	 dvHL+JlkYEhIoHnF9J86mcJ4r3W2RxwoiTR7IuQGZzXpLcoHymFo2Mx3nOUqlA9tIF8B8
	 XkUSScyYwnpVLjx5LQP7lJt/FpfT1CStg95tEI0B0KAzO76fPmtk3GPsxpdiA77f1DChT
	 NaayyFR7na8JYyorbYjypgBzdisxqNPyO9NwQWr7UIksjuImGWKYH3Lxvg64rGmtB/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796396196;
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
	bh=cAYyjlW2RNXJPN4Pi7SwhpFMJax5Y42IBVKZqhV9mYE=;
	b=VcVpp81UBAvDtdMZxURXrXvhs75/UOWjhHm/oYJiZvJjLaVZg43MpEYFLeB+qmZ6RmvL
	 S+VwqLVZXq0e2wHxuvorS8yxNeihSnSsUafjn+4J85MyljFUe1sDj3m/oRNz3YzOWxJ/3
	 u4k85gLl2BAhBmobO5WvWLgz0QIDJ86UHZ+XxpDvcxoaeAUcUWhKLLF48VO6lmmBJ+nr4
	 3rJ9eMWe8GqSAokeJjRP4pVXXA+PgyOwFXrQ6OW1R0YBQtOiGM4367oY60w+pwNzWFECL
	 gAgjpvdGeCcMNx3r1ExPOGI3AsXGJW+ehMsx5P5yaPztVZ4JAREzAVU6GNEkzb/a/Zg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796396196;
	bh=cAYyjlW2RNXJPN4Pi7SwhpFMJax5Y42IBVKZqhV9mYE=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mP54vpHJmGS907LYVj8Xi7FvZwlW5CpNsUxHZ0toxhDqps7X3sdIszetjDsdVvC5T
	 +1lR6n68cMbvEJLgf2EhFfysha2HADxBVysY4SBo/LGEgwVG5cKjYnuJCV0LR0wNZt
	 UdP7l1nYIlKDN8uk9q4BuKmmeJf6PVaPl6Eh2NnKUTaU4yYIOGS81I64y8t/pee/F0
	 xXBmnMWkSdehWJKb+2VnmrEAI6YdZu1L+OgxRsJKSn04U0TDFafgw4KUDvC3AE8do2
	 k1rbVWAYsMRpEpgYvavU9kqn0xUjRrWIpoN1trdZXa8J7aw1tgNkiPDe3nuBEtgp8B
	 9jkZoL1STuviw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 27AA640DDE;
	Fri,  4 Dec 2026 14:56:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D6B57120
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:56:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C84A385FA0
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:56:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g8ym9sQ5m9gl for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 14:56:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E4B8485F90
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.11;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=dADNOev0
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E4B8485F90
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796396195; x=1827932195;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=cAYyjlW2RNXJPN4Pi7SwhpFMJax5Y42IBVKZqhV9mYE=;
 b=dADNOev0WZvVTth+rnY6YF4XlBfv4YHdclvAuYtr9dpXd9XdDcQaDPMM
 N5Qok4rEy3lZgIjDNN85vxHOERX5a0e2WhCyXbq+GwFkFdACzw9n+rywM
 KwP9b+iQeQJMqr2A5h5cCZ5ihYNYhDvYEEdNPhtwxHUpD3QXjHO9mLwLW
 bufkCTGuNddnbbqjNc0+ksVpi8QcbpkxQzKpsN3hh+6w2uKHthf4JY1sz
 Soql2r+P4rqKZuLLLHgpepaOQKgY67trI9TkY2HrlG36lnktgPRIupuFV
 VJgRXdTW0YRnfY2uvs8t7EUld2u4rgCHO+3lBAnQTSq0Hb0MK3zH9mrzL g==;
X-CSE-ConnectionGUID: yMxHqw0fSHqXFJzfq/clnw==
X-CSE-MsgGUID: NT3mLVb6SBmnjR1tNMvGow==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5279109"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5279109"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:56:33 -0800
X-CSE-ConnectionGUID: 2h9bM9A0SnOkb8cMvlNSKA==
X-CSE-MsgGUID: emRO5/bMTAGXyWJTdmwG1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14262433"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:56:32 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:56:31 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 06:56:31 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.37)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:56:31 -0800
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by IA0PR11MB7308.namprd11.prod.outlook.com
 (2603:10b6:208:436::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:56:18 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 14:56:18 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Frederick Lawler <fred@cloudflare.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Lobakin,
 Aleksander" <aleksander.lobakin@intel.com>, Alexei Starovoitov
 <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, "Jesper Dangaard
 Brouer" <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Michal Kubiak
 <michal.kubiak@intel.com>, "Keller, Jacob E" <jacob.e.keller@intel.com>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "bpf@vger.kernel.org"
 <bpf@vger.kernel.org>, "kernel-team@cloudflare.com"
 <kernel-team@cloudflare.com>, "stable@vger.kernel.org"
 <stable@vger.kernel.org>
Subject: RE: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation failure
Thread-Topic: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation
 failure
Thread-Index: AQHdgrFdUbhdxIKvPEOEhKMrpTNZ+bdM+caQ
Date: Fri, 4 Dec 2026 14:56:18 +0000
Message-ID: <CH3PR11MB5668950F9302A47B6540967B63E54A2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
In-Reply-To: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|IA0PR11MB7308:EE_
x-ms-office365-filtering-correlation-id: add0e5c3-b2e1-4359-fdd1-08df5216c077
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|366016|23010399003|1800799024|11063799006|261009223027099003|921020|22082099003|18002099003|260925021911599003|260925022911599003|56012099006|260925021311599003|10067099003|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: 6O+Q0fsRNvZGcj18puTyUb5YbwO4JixbkGespopAk0esxf8bAi+Xpo5hF3MoEEbZ3UYPTlObyABltsgAgo8E5TxLVlR1j/HM3MqClFY+N9+stXk2g/ySOB1+tU9al/dml2msGtX0VkMKY1xTjdR5DG97v3GrSQlErzyO6hQLh7JeeBKkj4pYa4HHHCFAmUJcrd5UGxJoDutorhXwsOEmzLLGV6ice7GLFyCO7iLhaqiy4U/gEvYxDLJ+62n7yuhEyPVhS0TehVAiRVT6AuEiYsGFvQGC+saLhgd9gf8HT9K/ZkCK7sE7b6n+F4WbRNnFz2NiXriJADApcnKbh1orFLm5f8cl4EIyzQo1KJ4H+h59z5ERq8fQfHdoFl9UyDwDDDtWaL3dTHMpeOZLiOG1Zhj+DyQ3tm/w8H5hr5xxxoqtnrHHganU0Xeq4pPL/Schi7g57GGPMn36hcOQdoNvfCLyVsDQCBvkoueXWoCQeIWxKBGH2daD/DVCWKT/zrDuHIzkpt7gPA+N/2QW0pU9e1ffihooxav3ntJbm4/7uD2HLT26Qx04yKYb6tbVcmO2j1gHyBc45rSo7OpqQkpqtH/yYuhrwXFffM91CJwubpZImaFauxCDrV3tXemkfT+Jn6EHuUx2tt2mF/Yr9xcCIRsBKNFwhJTosJxoy1Iif+ULlTOJa67AIq947s4cgZxgBTkwPkDiYyXeaVE87bZ1cjJbYD3MIHgMnxFHG1I0LSSu9MDwRhgFNbuHSrhssLI9
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB566895.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(56012099006)(260925021311599003)(10067099003)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZERWdHdCd3pMZUlWeFQ2NDgvbXdoRDg1R0VOclROZEVhbHJKK2NmQVIxNUNR?=
 =?utf-8?B?T1o2MlNyZGVtZVQ2aDVqTHRJV0tXSkhlNDY3R3lOd25rOWRLS0g1L25XOFpy?=
 =?utf-8?B?YitHNUs5YTVaa3ZqaFUvVFNqNGRqRHl1d01JTVRqSFM4ZnY0L3crRG1mN3E1?=
 =?utf-8?B?eXBHQkxkRXV2azEwQi9CNENNS1ZuQmFtYkVqR2ZJQVVOVGtiNmNXMHc1bXEy?=
 =?utf-8?B?Z3cxK1o0VFQzSkYrOW4vbFpQWHo3ME5OVGZ6SG5OTjlER2lwdGtqVitISVls?=
 =?utf-8?B?TzBKellpRDlpcHh4SnFHRnc2dG5XQ2M3aDgzN0RxWlBJOHZ0a1p5QllyNmFE?=
 =?utf-8?B?eUFFNTNtd2Rtem5nRnFBUVNhNkZZU0IzK3p5WTdIcHFNTENlSk9mOWJXRHdu?=
 =?utf-8?B?cGQ5YnhkdmZzdmsyNXFuVjZKSjRVNDFiYnArNGJSOEV0QnFhbFBtdjR4OU00?=
 =?utf-8?B?NXA0NnVDcCsyTXZ3citObCtXbEZwUnN6OGpMR05rM09DcCt5NHMvM0ljV2Rz?=
 =?utf-8?B?dTZBYm1nVkdwaFgwNHRVSUh0emYxZllFMlJRR0FCZVBodFkwcEE4enQ0UFhy?=
 =?utf-8?B?N0FFWEY5TzBiT0RGUU9tS2RCMjRIWkRoMU0vUURWU0NCUThBQkg5aUt6OXpq?=
 =?utf-8?B?KzdmZEMybnJCTGJ2ZlJMWkRnaEdyL0Uvb2g3YWlURWxYS3M1cUNwNitFNVFs?=
 =?utf-8?B?aW1qUlh1QVRvV2xpQkVxVXVDOFY5TkNCZytLbUZiTkJzOWdmMlJkeUxjK2U0?=
 =?utf-8?B?dHNpdnpYK2N1QjNseTJLYXJmdEh4VXJqMTg4QmVpMVViNTZEbDZoTmxxQUg3?=
 =?utf-8?B?ZUZ6MVRLNGRnYlVXUkk2NlVwaDF4b3l2Vk5YSWJmVkliU2VuVnBkbktCYmVh?=
 =?utf-8?B?QVVlMWwrYjN6YVFWTmNnaXFsLy8vWU9FSkI0a3hjaE9IMGtPT2ZmVE5pTi81?=
 =?utf-8?B?VHNmRzJrZzQwT0RCaGVhY1RndStyMUM5SHJVSVVIdjg1Sy85aC9wbzdVeFNv?=
 =?utf-8?B?cDgzZWM4UGd6MmMyTHYzMmhLaEhBMEFVTFVCdUdyWm5iS3A0QjJpYnhGbVRn?=
 =?utf-8?B?RDMrNUhJOFB4VHB0ajRaWFhZazJzYlZ3VkhjT1d3Z2hDOUhCK2JnWmdNTmlK?=
 =?utf-8?B?dSt0YkprZWk0eUZDT08vWm9hUm5MUU5Cd0U5Ym5uTmxHSk85N2gxaHd5M0JZ?=
 =?utf-8?B?b3BKcnp2b29uY2pmNjJtWEl0Z3psV2syZ2ptWXA2SCtmNE1VVkRocXNrZlJ6?=
 =?utf-8?B?WEVYYUFSUnB5U1RPT1FqZGtsNW5YZjkreURCVkN3elNMNnJiajFMeHNEdE5P?=
 =?utf-8?B?Y2N1SzNZTHBLN0J0VGowc2dCWVpnMzI1UkI0aHNrSFB0d04rM3FrTzYxTGwy?=
 =?utf-8?B?Vk1hWkZQRkp4bHFsbHh5WWE4WkNwY05pbkVrMkdlU3VFODNBN09FdmREWTFQ?=
 =?utf-8?B?TEVBaEFZaEVjc1ozd3M3KzYrTElGR2E2b3BGaUkyOTZ1V2dEWkpyTHRaTEtF?=
 =?utf-8?B?emdndFdzc2U3TmpVanF5WnQ1VTlmWFVic2pJem5zcjUwc1hTLzNIQXhzWkpD?=
 =?utf-8?B?aTBKd0U0aEkvZFdpc3hMeGg1bnpTa2hQd2NsSTBoTVUxSnJ2Tk9mbnZEQ1Bp?=
 =?utf-8?B?NndFVzFZdFZNUmNJdTI5bmRtTndrdHQxUFBWOHRQbm41MWVheS95ZkE0NHFs?=
 =?utf-8?B?a1lIZ0E0bHYwbHJrckQ5djd4aiswczdSUndqcmpoUG9peC9aVTcvVmhNR3RU?=
 =?utf-8?B?dTlFb0RUZTl5Tnh1Z0J5aXpuQ2ZEbWUzZlprM0huUGtwTVhLTXlBanRjR1ht?=
 =?utf-8?B?MGNGT2p2ZnB5Q0g0RkcxOEFJdnFYa2JROEUvTVVmU2EzbWZlSjh5ZldZYWIr?=
 =?utf-8?B?SzNjdHdsaS9sL3hJc0tPS1d6ZGdISkxBQTJQUk80M1MzOVoyWjlEVEppSkJL?=
 =?utf-8?B?UzNEeVc2N0hNdDRReTJHbW8wUlZ5a3dDMXZoR3NmRldCUWR4WUc5MXg3OXJa?=
 =?utf-8?B?YXFZd29oRjlXUkpJVGtTdnJwOURCNktDSWFMS3BQSUsxUHIxcGcvaXp4Vlkr?=
 =?utf-8?B?ano3bjl1OThybDhBS1lJTmVmNG5mZlYxK015STJraDdCMTRub0c0Z2MxUDhN?=
 =?utf-8?B?SVovT0F0b2pQS0ozVWhlZDZKRmxkRDc5dHZIZ2Ntd1hoYzYwOHVhcWNGai9W?=
 =?utf-8?B?TkYzTGZiTzZyT013WVJSaTRDSDI3ekY4OGZTOFlLK0dsRFlHbjdHdVY1eU1H?=
 =?utf-8?B?d2tQdnhFVk50VHIrQTdvd09EdUgrWksyT1dDWEk2NFVGMmlzNCtGTTlpVXJK?=
 =?utf-8?B?bVh1SFY2YmRRdXNTQU43YVVDM1FZY2xyTi9EZVAxcHVtN2JIZ1NnQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: cM/aorr80JOYeN+7J4JW+wuSOF4Ee1BEd338mNNON0OVqptpSmTJ0ZC/jm1Q/fX+8Mv5wBkVQ7AdOY0h4j1jd9nUcR+t6GWac9AcfzlWkNhIGYGcMex+rzbtIUD77bPW3nvbdf8RCInLEDd3ea3BBKHMFR7GmxHPOSQ/qo6ykMLN5X5CwOOul7kheMKVHtcVS0+/HrDG2hXYlKf6CM+PtuDnYt95XKs6qJkDsCSjqff16bQxQ5fhnhNT7vW03KyCR/02ABHTBKxCSmZSwy8zCq04Nb1PCZzW4og0qBt2lQ7vC9x6PnmiBXqt8V7g6Nz5NHojE3cx1MfiUrNwc+AgDg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: add0e5c3-b2e1-4359-fdd1-08df5216c077
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 14:56:18.0721 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VljMl0osoLPW/wfhrAtIzSBi0ZyEFVHD1MouzwA5/jT9mTGYA+PoPKJidIuXyEpT91eb2A22ldVBozYCSVWMTjVgBoBNI0c75B/zfI5/HmM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7308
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogRnJlZGVyaWNrIExhd2xl
ciA8ZnJlZEBjbG91ZGZsYXJlLmNvbT4NCj4gU2VudDogVGh1cnNkYXksIERlY2VtYmVyIDMsIDIw
MjYgMTI6MDIgQU0NCj4gVG86IE5ndXllbiwgQW50aG9ueSBMIDxhbnRob255Lmwubmd1eWVuQGlu
dGVsLmNvbT47IEtpdHN6ZWwsIFByemVteXNsYXcNCj4gPHByemVteXNsYXcua2l0c3plbEBpbnRl
bC5jb20+OyBBbmRyZXcgTHVubiA8YW5kcmV3K25ldGRldkBsdW5uLmNoPjsNCj4gRGF2aWQgUy4g
TWlsbGVyIDxkYXZlbUBkYXZlbWxvZnQubmV0PjsgRXJpYyBEdW1hemV0DQo+IDxlZHVtYXpldEBr
ZXJuZWwub3JnPjsgSmFrdWIgS2ljaW5za2kgPGt1YmFAa2VybmVsLm9yZz47IFBhb2xvIEFiZW5p
DQo+IDxwYWJlbmlAcmVkaGF0LmNvbT47IExvYmFraW4sIEFsZWtzYW5kZXIgPGFsZWtzYW5kZXIu
bG9iYWtpbkBpbnRlbC5jb20+Ow0KPiBBbGV4ZWkgU3Rhcm92b2l0b3YgPGFzdEBrZXJuZWwub3Jn
PjsgRGFuaWVsIEJvcmttYW5uDQo+IDxkYW5pZWxAaW9nZWFyYm94Lm5ldD47IEplc3BlciBEYW5n
YWFyZCBCcm91ZXIgPGhhd2tAa2VybmVsLm9yZz47IEpvaG4NCj4gRmFzdGFiZW5kIDxqb2huLmZh
c3RhYmVuZEBnbWFpbC5jb20+OyBTdGFuaXNsYXYgRm9taWNoZXYNCj4gPHNkZkBmb21pY2hldi5t
ZT47IE1pY2hhbCBLdWJpYWsgPG1pY2hhbC5rdWJpYWtAaW50ZWwuY29tPjsgS2VsbGVyLA0KPiBK
YWNvYiBFIDxqYWNvYi5lLmtlbGxlckBpbnRlbC5jb20+DQo+IENjOiBpbnRlbC13aXJlZC1sYW5A
bGlzdHMub3N1b3NsLm9yZzsgbmV0ZGV2QHZnZXIua2VybmVsLm9yZzsNCj4gYnBmQHZnZXIua2Vy
bmVsLm9yZzsga2VybmVsLXRlYW1AY2xvdWRmbGFyZS5jb207IHN0YWJsZUB2Z2VyLmtlcm5lbC5v
cmc7DQo+IEZyZWRlcmljayBMYXdsZXIgPGZyZWRAY2xvdWRmbGFyZS5jb20+DQo+IFN1YmplY3Q6
IFtQQVRDSCBuZXRdIGljZTogRml4IHBhZ2UgZmF1bHQgb24gWERQX1BBU1Mgc2tiIGFsbG9jYXRp
b24NCj4gZmFpbHVyZQ0KPiANCj4gSW4gdGhlIFhEUF9QQVNTIHJlY2VpdmUgcGF0aCwgeGRwX2J1
aWxkX3NrYl9mcm9tX2J1ZmYoKSBjYW4gcmV0dXJuIE5VTEwNCj4gd2hlbiBpdCBjYW5ub3QgYWxs
b2NhdGUgYW4gc2tiIGhlYWQuIElDRSBjdXJyZW50bHkgY2xlYXJzDQo+IHhkcC0+ZGF0YSBiZWZv
cmUgY2hlY2tpbmcgZm9yIHRoYXQgZmFpbHVyZSwgdGhlbiBwYXNzZXMgdGhlIGJ1ZmZlciB0bw0K
PiBsaWJldGhfeGRwX3JldHVybl9idWZmX3Nsb3coKS4gVGhlIHJldHVybiBoZWxwZXIgbmVlZHMg
eGRwLT5kYXRhIHRvIGZpbmQNCj4gYW5kIHJlY3ljbGUgdGhlIHBhZ2UtcG9vbCBidWZmZXIsIHNv
IHRoZSBOVUxMIHBvaW50ZXIgY2FuIGNhdXNlIGEgcGFnZQ0KPiBmYXVsdCBpbnN0ZWFkLg0KPiAN
Cj4gTGVhdmUgeGRwLT5kYXRhIGludGFjdCBvbiB0aGUgZmFpbHVyZSBwYXRoIHNvIHRoZSBoZWxw
ZXIgY2FuIHJlY3ljbGUgdGhlDQo+IGJ1ZmZlcjsgaXQgY2xlYXJzIHRoZSBwb2ludGVyIGFmdGVy
d2FyZC4gT24gc3VjY2VzcywgY2xlYXIgdGhlIHBvaW50ZXINCj4gb25seSBhZnRlciB0aGUgc2ti
IGhhcyB0YWtlbiBvd25lcnNoaXAgb2YgdGhlIGJ1ZmZlci4NCj4gDQo+IE9ic2VydmVkIG9uIGEg
cmVhbCBtYWNoaW5lLiBQYXRjaCBub3QgeWV0IHRlc3RlZCBvbiBhIHJlYWwgbWFjaGluZS4NCj4g
DQo+IEJVRzogdW5hYmxlIHRvIGhhbmRsZSBwYWdlIGZhdWx0IGZvciBhZGRyZXNzOiBmZmMwZTA4
NWZhMDAwMDEwIFBHRCAwDQo+IE9vcHM6IE9vcHM6IDAwMDAgWyMxXSBTTVAgTk9QVEkNCj4gUklQ
OiAwMDEwOmxpYmV0aF94ZHBfcmV0dXJuX2J1ZmZfc2xvdysweDMzLzB4NTAgW2xpYmV0aF94ZHBd
DQo+IENvZGU6IDUzIDQ4IDg5IGZiIGY2IDQ3IDM0IDAxIDc0IDE2IDhiIDQ3IDMwIDQ4IDhiIDU3
IDE4IDMxIGY2IDQ4IDhkIGJjDQo+IDAyIGMwIGZlIGZmIGZmIGU4IGQ3IGZkIGZmIGZmIDQ4IDhi
IDNiIGU4IGJmIGVkIGZmIGZmIDMxIGQyIDw0OD4gOGIgNzgNCj4gMTAgNDggODkgYzYgZTggNjEg
ZmQgZmYgZmYgMzEgYzAgNDggODkgMDMgNWIgZTkgYTEgM2UgNWINCj4gUlNQOiAwMDE4OmZmODBl
ZjUxNGNjYjdiYTAgRUZMQUdTOiAwMDAxMDI0Ng0KPiBSQVg6IGZmYzBlMDg1ZmEwMDAwMDAgUkJY
OiBmZjgwZWY1MTRjY2I3YzIwIFJDWDogMDAwMDAwMDAwMDAwMDAwMA0KPiBSRFg6IDAwMDAwMDAw
MDAwMDAwMDAgUlNJOiAwMDAwMDAwMDAwMDAwMDAwIFJESTogMDAwMDAwMDA4MDAwMDAwMA0KPiBS
QlA6IGZmODBlZjUxNGNjYjdjYTAgUjA4OiAwMDAwMDAwMDAwMDAwMjQ2IFIwOTogMDAwMDAwMDAw
MDAwMDAwMA0KPiBSMTA6IGZmYmUxYzVmYjY0OTdlMDEgUjExOiAwMDAwMDAwMDAwMDAwMDAzIFIx
MjogZmY0ZWY2MjQwZDM0YTZhMA0KPiBSMTM6IDAwMDAwMDAwMDAwMDAwMDAgUjE0OiBmZjRlZjYy
YmQ5YWJlNDAwIFIxNTogMDAwMDAwMDAwMDAwMDUzNg0KPiBGUzogIDAwMDAwMDAwMDAwMDAwMDAo
MDAwMCkgR1M6ZmY0ZWY2MjlmMjAzZjAwMCgwMDAwKQ0KPiBrbmxHUzowMDAwMDAwMDAwMDAwMDAw
DQo+IENTOiAgMDAxMCBEUzogMDAwMCBFUzogMDAwMCBDUjA6IDAwMDAwMDAwODAwNTAwMzMNCj4g
Q1IyOiBmZmMwZTA4NWZhMDAwMDEwIENSMzogMDAwMDAwMzQwODJkZDAwNCBDUjQ6IDAwMDAwMDAw
MDA3NzFlZjANCj4gUEtSVTogNTU1NTU1NTQNCj4gQ2FsbCBUcmFjZToNCj4gIDxUQVNLPg0KPiAg
aWNlX25hcGlfcG9sbCsweGQ2Zi8weGYxMCBbaWNlXQ0KPiAgX19uYXBpX3BvbGwrMHhiZi8weDIw
MA0KPiAgYnBmX3RyYW1wb2xpbmVfNjQ0MjQ5OTMzMisweDc5LzB4MTIzDQo+ICBfX25hcGlfcG9s
bCsweDUvMHgyMDANCj4gIG5ldF9yeF9hY3Rpb24rMHgzMjUvMHg3YzANCj4gIGhhbmRsZV9zb2Z0
aXJxcysweGQzLzB4MjcwDQo+ICBydW5fa3NvZnRpcnFkKzB4MjUvMHgzMA0KPiAgc21wYm9vdF90
aHJlYWRfZm4rMHhmMy8weDIyMA0KPiAga3RocmVhZCsweGZkLzB4MjQwDQo+ICByZXRfZnJvbV9m
b3JrKzB4MTJlLzB4MTkwDQo+ICByZXRfZnJvbV9mb3JrX2FzbSsweDFhLzB4MzANCj4gIDwvVEFT
Sz4NCj4gDQo+IEZpeGVzOiA5M2Y1M2RiOWY5ZGMgKCJpY2U6IHN3aXRjaCB0byBQYWdlIFBvb2wi
KQ0KPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZyAjIDYuMTgrDQo+IFNpZ25lZC1vZmYtYnk6
IEZyZWRlcmljayBMYXdsZXIgPGZyZWRAY2xvdWRmbGFyZS5jb20+DQo+IC0tLQ0KPiAgZHJpdmVy
cy9uZXQvZXRoZXJuZXQvaW50ZWwvaWNlL2ljZV90eHJ4LmMgfCAzICsrLQ0KPiAgMSBmaWxlIGNo
YW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQ0KPiANCj4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2ljZS9pY2VfdHhyeC5jDQo+IGIvZHJpdmVycy9u
ZXQvZXRoZXJuZXQvaW50ZWwvaWNlL2ljZV90eHJ4LmMNCj4gaW5kZXggMzVhNDgwYTFlMTcyLi5h
NGI3ZDc3MmUyMWUgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2lj
ZS9pY2VfdHhyeC5jDQo+ICsrKyBiL2RyaXZlcnMvbmV0L2V0aGVybmV0L2ludGVsL2ljZS9pY2Vf
dHhyeC5jDQo+IEBAIC0xMDQxLDcgKzEwNDEsNiBAQCBzdGF0aWMgaW50IGljZV9jbGVhbl9yeF9p
cnEoc3RydWN0IGljZV9yeF9yaW5nDQo+ICpyeF9yaW5nLCBpbnQgYnVkZ2V0KQ0KPiANCj4gIGNv
bnN0cnVjdF9za2I6DQo+ICAJCXNrYiA9IHhkcF9idWlsZF9za2JfZnJvbV9idWZmKCZ4ZHAtPmJh
c2UpOw0KPiAtCQl4ZHAtPmRhdGEgPSBOVUxMOw0KPiANCj4gIAkJLyogZXhpdCBpZiB3ZSBmYWls
ZWQgdG8gcmV0cmlldmUgYSBidWZmZXIgKi8NCj4gIAkJaWYgKCFza2IpIHsNCj4gQEAgLTEwNTAs
NiArMTA0OSw4IEBAIHN0YXRpYyBpbnQgaWNlX2NsZWFuX3J4X2lycShzdHJ1Y3QgaWNlX3J4X3Jp
bmcNCj4gKnJ4X3JpbmcsIGludCBidWRnZXQpDQo+ICAJCQljb250aW51ZTsNCj4gIAkJfQ0KPiAN
Cj4gKwkJeGRwLT5kYXRhID0gTlVMTDsNCj4gKw0KPiAgCQl2bGFuX3RjaSA9IGljZV9nZXRfdmxh
bl90Y2kocnhfZGVzYyk7DQo+IA0KPiAgCQkvKiBwcm9iYWJseSBhIGxpdHRsZSBza2V3ZWQgZHVl
IHRvIHJlbW92aW5nIENSQyAqLw0KPiANCj4gLS0tDQo+IGJhc2UtY29tbWl0OiBjMWMzOTEzN2Rj
YzMxMzQwMTA1NjZmZjI5YTgxYzkzMTI0ZWZhNTM5DQo+IGNoYW5nZS1pZDogMjAyNjEyMDItaWNl
LXhkcC1maXgtdXBzdHJlYW0tYzFjMjViMDU0N2JkDQo+IA0KPiBCZXN0IHJlZ2FyZHMsDQo+IC0t
DQo+IEZyZWRlcmljayBMYXdsZXIgPGZyZWRAY2xvdWRmbGFyZS5jb20+DQoNClJldmlld2VkLWJ5
OiBBbGVrc2FuZHIgTG9rdGlvbm92IDxhbGVrc2FuZHIubG9rdGlvbm92QGludGVsLmNvbT4NCg==
