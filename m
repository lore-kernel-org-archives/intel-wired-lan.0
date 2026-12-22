Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB092606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 09:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Jim39aFE;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RD2GLf7W
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 821AA80CBD;
	Tue, 22 Dec 2026 09:55:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vetatOGOUdlq; Tue, 22 Dec 2026 09:55:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EDF3480D16
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797933339;
	b=P7mTnVONic9APXJtCZ2FMXv3Gc+9YLBBFMZz7wuKcpbrX0lSY35oMF5icGNQXJwHBPAU
	 aAid/YcRuBHredQuGh9Jy4r4vEYYHoRTsciUBxAOIc9q2NZj5E3Y8nzU4GNSlP4T2GyCd
	 se6ZNVG0VUgUhjXKQRwfdKE+7FG4u+JyEBVDJhsSVgTamN5sf9Q36/EYmSuiYlQO80/+o
	 FRhkRPd7htXRAIC9XIMguJR/gRTs7upb0tcNqGoK5UsfISaXXnsNIKt/YzyjZJLkpPZqu
	 KZWCr72gLsOdUucG5FigUypeKCyO0jb1jz3XIXqA8hIq8DFSPsvlQVbjhElTzaDLL4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797933339;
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
	bh=uYdyEhhdZ8ggR/MdCshBOJ3IF3lFM0CVkGjCwMb2a5c=;
	b=c3LRSu1o6YtY8bcMxvHPh5YWjlwbJnKJPiz02fISN1UMxGMcNp9vCIDe2dTsaZrm0Fvm
	 z543vq9hdfHbQDFGdZZlxwA/FWAShpIIUMNukMAfOoJY+bcwXbajrrEJR5XE7/+APGMXW
	 9tlvRw7LqaeAgWThOWd0RrE00BykdFu1h3zOGW77YVnkF94PBtrh5L2uiC+1X4e180BUS
	 Gi2Fie1gvGMZHUiBWYh2Juyd955NkrJC4ahzP58r6uh25XcK2CJb+kSfuj2Y6sCKbIjuB
	 Si5o/o1twA01I6JZCF1oETmA8aOJrBS/wLFlOZUMOwzcmpCx3KCe1EFjVNTA/0xyQPA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797933339;
	bh=uYdyEhhdZ8ggR/MdCshBOJ3IF3lFM0CVkGjCwMb2a5c=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Jim39aFEzTFZ8R2dsgQ2ALUGtwgNArmFyDrAnBTBbI+pf3EvVlFKuaqTtzAYgLn40
	 Lg3B+noDmehDDG9+fQ23cVS0mz+RzKG2IeMOb4SJ6yqkj6nOP+N46n/AqMhUpU6qV6
	 u7gL81kdb0MrnD/x76lxsh4eSIMzGx0/gVA7YF3maoLAdZGI5yO4W4KiWSXZLeY3ua
	 xdDXYCnwCG7ZIs2c5JeOaMFjakLaEzm4plOZ6OtAaBoIx7VSyHsgi38CSbmoZOTCCn
	 1Py/h6rkczES0XVPVuJydaYRSK7+/Oh42tOv+w3ZenYESkIzG3wFaepwE6LTCOVUig
	 gAVukDGGZrJ7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EDF3480D16;
	Tue, 22 Dec 2026 09:55:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9D74FBF4
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 09:55:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8EF0A406A8
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 09:55:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uGS7FS7OJD7W for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 09:55:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8F0B1406A7
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.19;
 helo=mgamail.intel.com; envelope-from=konstantin.ilichev@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=RD2GLf7W
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8F0B1406A7
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 09:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797933337; x=1829469337;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=uYdyEhhdZ8ggR/MdCshBOJ3IF3lFM0CVkGjCwMb2a5c=;
 b=RD2GLf7WmrT3tWDFu67CRHjYqZkOHsgfQitSq14/Rz33AFR5elHwukOZ
 m7NygK0Hb9+SGtylV8cxdK8XgNrg6CsfYtiU3omEoRRf7KGWztGhPutBy
 hG5ox8CRWXjpyIFpVkQQJrkedile6zx2orMnPB1L5gteebBfl/7t/UIH5
 JGmJ44LMO09a3+n2lR9LFXPKMViaUwQyCXavEn5MJ1b0z2Krow5HbyAve
 wmXzUUeAhJswF1QeAxQt2q/X0o1oq1oROQX78k53B19zXB5gSSf6tYC3u
 hQti6qwU0yviLknZjzQnnMhz1SIFm23Gg5AUVPNlHbuKXt3hKPO1ecIC6 Q==;
X-CSE-ConnectionGUID: w1/2KY9XSy6gwgx1cU2yrw==
X-CSE-MsgGUID: YTZ1VmQsSbmxcltG58XrYw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7099973"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7099973"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:55:36 -0800
X-CSE-ConnectionGUID: M/+Rc9HPRXexdfFDz3/aNA==
X-CSE-MsgGUID: lk5mJiI8R3ObVQLP4dCQBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="10582933"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 01:55:35 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 01:55:34 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 01:55:34 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.66)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 01:55:34 -0800
Received: from SA1PR11MB6613.namprd11.prod.outlook.com (2603:10b6:806:254::9)
 by SA1PR11MB6896.namprd11.prod.outlook.com (2603:10b6:806:2bd::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 09:55:32 +0000
Received: from SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106]) by SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 09:55:31 +0000
From: "Ilichev, Konstantin" <konstantin.ilichev@intel.com>
To: "Lobakin, Aleksander" <aleksander.lobakin@intel.com>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "Korba, Przemyslaw"
 <przemyslaw.korba@intel.com>, "Loktionov, Aleksandr"
 <aleksandr.loktionov@intel.com>, "Salin, Samuel" <samuel.salin@intel.com>
Subject: RE: [PATCH iwl-net 1/5] idpf: fix completion descriptor stride for
 queue scheduling
Thread-Topic: [PATCH iwl-net 1/5] idpf: fix completion descriptor stride for
 queue scheduling
Thread-Index: AQHdj09JkNeiJFCJuk+l95+4tAnBoLdniOmAgAFNIqA=
Date: Tue, 22 Dec 2026 09:55:31 +0000
Message-ID: <SA1PR11MB6613486732C4C6BD328446C48458A@SA1PR11MB6613.namprd11.prod.outlook.com>
References: <20261219002359.3255522-1-konstantin.ilichev@intel.com>
 <20261219002359.3255522-2-konstantin.ilichev@intel.com>
 <72a7ce43-eeca-4c22-8364-8e47852a33af@intel.com>
In-Reply-To: <72a7ce43-eeca-4c22-8364-8e47852a33af@intel.com>
Accept-Language: en-US, ru-RU
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR11MB6613:EE_|SA1PR11MB6896:EE_
x-ms-office365-filtering-correlation-id: 8dd5d8ae-e1f9-4163-8817-08df6011b77f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|261028144727099003|10067099003|56012099006|11063799006|4143699003|261022075727099003|261022105027099003|261026140227099003|38070700021|18002099003|22082099003;
x-microsoft-antispam-message-info: F4y9aBJnOM19Hr2Imf6owS6Glq1f9WCzE3f9jmMsSkSTJEf6tvH8SLF4xHvXR5acygDffNUVuBftN/ZizjERNF0uW+/KWajAT/evlsGFs6suQcDucqYmMxPWRZrmioljD1x6da2PUuF79kquW9VaJ2OrbenthC7zLiNmt9lji1pT4fOQTho5ozTPqYHOi9Mmudl7T0SNVS2GmawC66Cl5NRiv0k0fJCHCFZ2PkaGXBxZ/cjYCFt9t5goxySFkedZ46MhvNWeTqh/JyIz20YSd8rkEK/d53qQzWYwWxjqprd/voOYUpctE8/ysXl3Z603l1nTydqNeTbe71qrtbKzh82yLWf7jrNns06K4owXQBJby9EnBDU895J3R4ZULUtDBesZML75YVdwQQ7EfUyf66D7I/yBIfRxRaImCLX2gHjcrfTb4clVf3Ogvh+L66lfu2vtW3uinL5GdZ/86QTKvGsefObvMZ6QVebOzeofcPt1hAsQmjB4yHQa9QXISVkxoOhqkWc3LASpfYEAUh48yJBqAJv22mnCdkmzGmLQMBOB85j08VAmBIlMzaIMe8+ur1Jy8/JLeGrJpgTKfFXfp8sPH3F7kVBq9ZCEw+66oYm9MNIx9ij16A10anbB5junEkgLAwq5XrBhO7CfGxOawQvv8IAndgpEtwrqu/kfQXvcxZuN3AAAGRjSh5smfaxgf2qVXTCGIJxqIFb5FTiuf3xyVf5ywra0lBQu4iA87C8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR11MB6613.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(261028144727099003)(10067099003)(56012099006)(11063799006)(4143699003)(261022075727099003)(261022105027099003)(261026140227099003)(38070700021)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OXRBTVNYVmJVWmpBSmtiQVFwVXlDMm1PZmNBbVNsQ0tkZVZ2bk9LN2dsK3V0?=
 =?utf-8?B?bTFNOEdhUkcwY1lNRHpNeFNsdHN1N283QWNNbmZUb0tFNHY3U0NUa2lUWmVK?=
 =?utf-8?B?SkVuRWJoVmp4TlFGbkNqdHJDK1BDT0VVenljQURuaWQrbWlmQytHa1dvTGdw?=
 =?utf-8?B?NGVIWkM5dUVjRkVhSW1oandyK0VzUzRZblJ4ZmxBUDE0c3ZoL2wzNG1CWGM3?=
 =?utf-8?B?THphQ0xSdkx6SUdRalFzRy82YllVY3B3M21kUEJVRGgvMTRoN3VoTUpRVEMw?=
 =?utf-8?B?bmdCbkpEcE5vaXU5NitxSy92UFpFTHpabW5rQ1NzMVNCZG1jV0ZmanVWRkQ5?=
 =?utf-8?B?WTlXR1NOQlBWU3NnVXVwbTRhbGUyQmtWZWFOUHVYd2V2Z0ZEaVhOQkdNY1lq?=
 =?utf-8?B?YTBtWktrelRoaFl5aThHUURWMTRvTStCU2Q2TGFmcVRpa2FEZU1ua2poWEZW?=
 =?utf-8?B?Zm5kSktZdjRLVkpTOFVBUDBZc2ZBeGVIV0NzYkp0UFJiK0V6V0dtMnJWRks4?=
 =?utf-8?B?SitveGtTZGdvcjdPdjdNbzkyT1cySVZVdG1Tc1h3Y3FLOC83akJLZ3M5ZzVT?=
 =?utf-8?B?ajVhMmFrdjVzK2swVHFBQjlHeW9BUTFUc0ViV1ptaEtHNXpaQWZYMUd1UmU2?=
 =?utf-8?B?dXRzOFBPc1ZYZkJYK0R6eXdPSUdsZ3BwZUVEWHFyNXA0NDYra2Q4UVd2dzJO?=
 =?utf-8?B?Zk9yM1g4N21XaG9GazR0VFZnZlhFM0xud3F5enhkQlJWVjBobEI4U3hXeWNM?=
 =?utf-8?B?U0F6WFkyblovNnVMdVNiNXMvNnJtSXJHOGZWUUY5WkRXSmpxdll5TEFlQUM5?=
 =?utf-8?B?eE54L0Z0VWVHN0o5L2ZROE1EUXpYUEtaVkNOVzlTS2VXYkI0SVp5QlRDbFYw?=
 =?utf-8?B?MlRnWGZYRmJEWHFuRmRJdkNwOWJYVmN3L21NY2dJdkFqMWxZRElWQS9Xbita?=
 =?utf-8?B?RFVyQXRmUjBjTkptYlFSUkJ2QitNbm42MldqQytBRllzM3ZiY3g4OUtxUlNx?=
 =?utf-8?B?eld5TStXeUQ1bkRKTmxmTVNEcFVySnV5c0pOTk5yZ1o2S3cyR0tRc0NtYXYv?=
 =?utf-8?B?WWhRYVpOT2JHK2JvNmpVZGZ0RTVEUUlEaDN0cnpuZE96YjBac01JU3oxM3ZO?=
 =?utf-8?B?bFlTa2MxL2w1bVlaVmlBNXdSZlFYNHk2VnZISk56VTRGQjlsOFdYVmtKQzBl?=
 =?utf-8?B?U0tYVGdIZnl2Wlk0RTZsRUU0U05wQWVwR0twRExQSmNYRHdjMlRUQWxVdUxm?=
 =?utf-8?B?KzJLNGdFL21vbE9XWXBNWjF2dXBzNEQrSERUTlVvOGpWSzJ0WW1nVi9KaXpI?=
 =?utf-8?B?VG9GckswTDYzcFh3KzFPWnNPZEFwN3FzWm9adDcrNGt3U1pYMFlEQWpYZXZZ?=
 =?utf-8?B?M0dhY012V2t2SWt5WU91Vkd5MDVVV1V1NWY4cXljaTRhNzFQeUtGZ25UNjlx?=
 =?utf-8?B?WDJ0dUR5cFlPUG5ZVnFVTllPallLcHhvd0RsQWZ3WUs0MDIyWDlmWnRKSGh1?=
 =?utf-8?B?cmJKWktuTEZvTUNlQ0crOCsvKzlKOThHUnRkbjdLMGJ2eUY4eE1IbEFSRyto?=
 =?utf-8?B?SzV6eG9BYkwvQVR1Wk5GL3o2VWdhT1JSV0I0OFl2Y0xwZmM1R2JJTmN0NmhZ?=
 =?utf-8?B?eGhFbDVUMFhXTkVScENiUVpmTlBIUitlUUtON3U3Wmc0S0o2Rmg2WENCbitI?=
 =?utf-8?B?WnVOdG9JVkRiZWtpZzBVT3NqeTJSZ0x6aG1OR2dmTlprTDZnNGF3MTZidjE5?=
 =?utf-8?B?TkUwbEVlQjUxa05uSzdsRGIzWFdJMmE3Zy9WcjIrWUlwVGt6dnJWN01lKytY?=
 =?utf-8?B?TEF1cDlSS2xzdkRQUUhsS0pVcE9GcWxCSVp2UE1TSUovRUZnek5UMEFmZEpH?=
 =?utf-8?B?TFQ0bnhveGdwMjc1MWk1UzF3T2htQ3hFZFNQeXp4VUtNeHl1WllNTWx2NUVI?=
 =?utf-8?B?aUVqa25UWWNRWkgxLzVvblZ0Q0FSaW5hWDZONll1N3J4b0w1QmRMOWJwMmNk?=
 =?utf-8?B?Y2V4QTNwc3grNWVQZklJWjMvdlNwai9valdkZkp3bUNybi9USmFoUmhyV1pR?=
 =?utf-8?B?QU53U09VTk1lRTQ0c01sUVVud0dzOXpFODVxem9mT0pkZGxpU1lkMjNMNllr?=
 =?utf-8?B?d0g4a1Q4bWhhNXBrNW51bXVHWVlKeTlhR2FLK1o3dDhrUGVzZE91ZzQ0bG12?=
 =?utf-8?B?TE1zajNwQ2tsSFJrT2FISG5PUHpTOVNMUm9oajdHMGRxYXZNMnFta3dTMlVj?=
 =?utf-8?B?V3YyYXlJZDZXaGdKU3RRTmozNDZMVTlXL0ZrUmdheDhRZ2pjUXFab1g4eWMv?=
 =?utf-8?B?aUh5cjZSSHUyalNNY1h4YnVXUmRxaU1BbWsybmIwY0xZUmRrMDZQdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: cnuHYRBHIVWTFdAcLLkHUPqXs2ZI/8kWSakqjbu6AOJ3V6xd9c1P9aRyfDCIJ1OYJscDDtItXPyfegwtKk06eq2WuSc+XwOCtN4+NZs0Z6SWxk5ZsVy1D5HQVw+IXdd7kMTaT+xCej7+iEBd28dXhU9pEob3Jn7PAStPsM6w4rLejsfCDNQ8pMJ97UJ5yiaD9Gyd18Us07R+GUsuURFkv+dlgGmFkueVwRM6EU400uGJVWFXU9C5nGRcSt+tnDxKi2ivuObxmR8P3wrTG1ZyUewXVUcsfu6EUH5Z4A949mMrK72HQWtmRs+FKDFsuC2lWvqw5xeiC3CyOAKlDRD6aw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR11MB6613.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8dd5d8ae-e1f9-4163-8817-08df6011b77f
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 09:55:31.8632 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: apygQcgFxW72vaXDPSRz0TU14e9Uyj4XzxuLTbaPDE78bYz6kQeIe7/8D5TW2+Xg6kEVed+avl18+rQ3VV/H/mGB5vRi4dmn8sDQ3l92tlk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6896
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQo+ID4gRml4ZXM6IGMyZDU0OGNhZDE1MCAoImlkcGY6IGFkZCBUWCBzcGxpdHEgbmFwaSBwb2xs
IHN1cHBvcnQiKQ0KPiA+IEZpeGVzOiBjZmU1ZWZlYzkxNzcgKCJpZHBmOiBhZGQgNC1ieXRlIGNv
bXBsZXRpb24gZGVzY3JpcHRvcg0KPiA+IGRlZmluaXRpb24iKQ0KPiANCj4gVGhpcyB0YWcgaXMg
d3JvbmcsIHdlIG5ldmVyIGNsYWltZWQgdG8gYWRkIHF1ZXVlLWJhc2VkIHN1cHBvcnQgZm9yIHJl
Z3VsYXIgVHggaW4NCj4gdGhlIFhEUCBzZXJpZXMuDQoNClRoYW5rcywgYWdyZWVkLiBUaGUgWERQ
IHNlcmllcyBkaWQgbm90IGFkZCBxdWV1ZS1iYXNlZCBzY2hlZHVsaW5nIHN1cHBvcnQgZm9yIHJl
Z3VsYXIgVHgsIHNvIEkgd2lsbCBkcm9wIHRoZSBGaXhlczogY2ZlNWVmZWM5MTc3IHRhZy4NCg0K
VGhlIDgtYnl0ZSBjb21wbGV0aW9uIGRlc2NyaXB0b3Igc3RyaWRlIHdhcyBhbHJlYWR5IHByZXNl
bnQgaW4gYzJkNTQ4Y2FkMTUwLCB3aGljaCBpcyB3aHkgSSB3aWxsIGtlZXAgdGhhdCB0YWcuDQoN
ClNpbmNlcmVseSwNCktvbnN0YW50aW4NCg0K
