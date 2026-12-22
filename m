Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05BAF606A33B
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 11:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ez5MW/4O;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XWnB7OOC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D5CEC6078F;
	Tue, 22 Dec 2026 11:30:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 93YwZj3TzMJs; Tue, 22 Dec 2026 11:30:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1121060876
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797939029;
	b=H9FbDunXNB66pNqPu6+qnkkfTI0woGvKXg3C/+gfJwnHbfjbjGtUB6NIWI+2JD6IM4mG
	 c1+lYO/5ksfyAdbcuS5BlXZMjryylykVb0VlOo2mDgeZLuooQYFKfXtYp18YV3oj9fMFn
	 t/3BmP3DgcJa6r8865K5Okl7h2ktUJItxfOp6ZHM+XVAGHnbxonzW2kS4+1li9/kX79MH
	 RMPAXSAd2ZAhORXE5XNS4lX7H6okbJASB/zXTIQyTv+Ptb5TXKsgO0HK9wU9lj1Omc987
	 NKPSbobl8ioyagvXYlOtq0aqC1MCTqMrzwFC67+aGtvJFjZz97MCumyhT0CITnZHp9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797939029;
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
	bh=Vmo9e7VXo1Vc3rXkn6T8lIwoyStFatNyyYc9EcUdduY=;
	b=cLNOgvmIiLzdG608eqDZsLrSDwyRZA8YK2VgwZpv8vfmkBEGtqHwDdbxwPIqGz8UH6kf
	 iaDUziWVs5bLKt3BG6EWmz7gXy8c9R3FyvWDUbDBGC7mPN3GZ6BRNNaAlqTCcV0RRXE3U
	 Wky/jteK5nBDTg4z/qg14pQ4XUQmSJsTe+nb0d1mVHx4nm038TsXbzxjeJgQSd4oIv43S
	 YgQdOL843HM1B2CphcrFo1gxkG61MJfgefI1xaaZpEpf3an8Hn1A3xsfrUEvS6eva2vXi
	 5YePcPyzAyGKvJXvS1cKGsJlx5yrMt6TEfjRhyiXkwW1RvFtjEqg6SQuv57txwn3vAA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797939029;
	bh=Vmo9e7VXo1Vc3rXkn6T8lIwoyStFatNyyYc9EcUdduY=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ez5MW/4O+5qmaruPrgAk9XPXgf0qB8wy4c5kmibGn+CP6Wg2gGNp3ewVw1lcNrOah
	 BhDgUnfEdHBm3VR74As15PaT9kgyK9uGb2KzD4soukAQ0hJapcehUsHXtoLcVNRj7J
	 RyGdx8EIhHO0rZ581YN7YCV9ZvRzKtoW2k3E+tWkAlx+3iCYemHQqSbJUzxM1UOuon
	 QA3RcatqRbIc2f5b0r037RRpxiykWGoM4I1RDdzJRZaaNkSzZXwlRKjc1FrKRPPEhp
	 oet2MExYsv8CMKwhuiNLMW+btQi8dUG0eykXoNWRYH80mCqpkRy7ln6YzD1eY9n2HF
	 z7FVM0B2dvNCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1121060876;
	Tue, 22 Dec 2026 11:30:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C31D3BF4
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 11:30:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A9D5240226
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 11:30:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F9ClVg7H2opB for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 11:30:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B97D640201
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.11;
 helo=mgamail.intel.com; envelope-from=konstantin.ilichev@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=XWnB7OOC
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B97D640201
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 11:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797939027; x=1829475027;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Vmo9e7VXo1Vc3rXkn6T8lIwoyStFatNyyYc9EcUdduY=;
 b=XWnB7OOCzxTrFs+vppQpqtw5NqrhU9S4qfWhHb3jr2VcOv5G8WEHkr3s
 dnBZ/HW3svPitVm/wiGnOqn+6fRDZBMeuJg6XqlRjq9k6Z8ts7jKmTBCe
 HlePI2re03Pv3IqgeWa5PPkyQPaajzckkJIU8ED3mkvRXO89A/HXt+xWO
 V9tG8qF2teCQeOTKQSeBsDhYaJxZKxREAXMiTWwTPJo70skvZZI29oZgW
 r5izGMFfkrQA8A0BMg4FwYaI2xqI2Es9Vje2WHLqpZgXCxmrIYc7ePpIY
 B5Bk00qB9ktaeGR/CZVtkUwmuwPoWhmlvdzypbsyJN9W30t+a00IzX1FA w==;
X-CSE-ConnectionGUID: G3DJwnrNTHCtLd19u2VZNw==
X-CSE-MsgGUID: BhNJn1pTRRWPKsYfoc/6RA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6957933"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6957933"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 03:30:17 -0800
X-CSE-ConnectionGUID: 7nydBE1LRz+exvQgxc8Pxw==
X-CSE-MsgGUID: 9CMcIRoET1K3iGY6SftqzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="16788589"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 03:30:17 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 03:30:16 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 03:30:16 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.2) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 03:30:15 -0800
Received: from SA1PR11MB6613.namprd11.prod.outlook.com (2603:10b6:806:254::9)
 by LV3PR11MB8604.namprd11.prod.outlook.com (2603:10b6:408:1ae::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 11:30:08 +0000
Received: from SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106]) by SA1PR11MB6613.namprd11.prod.outlook.com
 ([fe80::d915:2165:a5a8:9106%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 11:30:08 +0000
From: "Ilichev, Konstantin" <konstantin.ilichev@intel.com>
To: Damien Claisse <d.claisse@criteo.com>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "michal.swiatkowski@linux.intel.com" <michal.swiatkowski@linux.intel.com>,
 "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>, "Keller, Jacob E"
 <jacob.e.keller@intel.com>, "Lobakin, Aleksander"
 <aleksander.lobakin@intel.com>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, "andrew+netdev@lunn.ch"
 <andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>,
 "edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org"
 <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH iwl-net] ice: fix MSI-X max capped by the default queue
 count
Thread-Topic: [PATCH iwl-net] ice: fix MSI-X max capped by the default queue
 count
Thread-Index: AQHdkWzXrhu+UTzId0WKozGrINt/NLdo67wA
Date: Tue, 22 Dec 2026 11:30:07 +0000
Message-ID: <SA1PR11MB6613C7CF9D8C33B96A8003478458A@SA1PR11MB6613.namprd11.prod.outlook.com>
References: <20261221170052.1434785-1-d.claisse@criteo.com>
In-Reply-To: <20261221170052.1434785-1-d.claisse@criteo.com>
Accept-Language: en-US, ru-RU
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA1PR11MB6613:EE_|LV3PR11MB8604:EE_
x-ms-office365-filtering-correlation-id: 5e857c9b-1aeb-41a0-81c2-08df601eeeb9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|7416014|376014|56012099006|11063799006|6133799003|18002099003|22082099003|261021121427099003|261021123027099003|261026140227099003|261021135927099003|261022105027099003|261028144727099003|261022075727099003|261009223027099003|261102123227099003|261026121527099003|10067099003|38070700021;
x-microsoft-antispam-message-info: nWibY5lkNrfHsEKoXokQ2zBQntsMmIc/lEpPCMHK0D+tnVVFZA0U9G4t8EuDDYtbWMFvLOlQlsvFkMgFWWKK5oTK3SYtAu2EjYuXug5yVjYoK/XALPef5ITCSRkyIajZTzavKnx9OH/L7wib+SkJfMjzquMPH+iR08HPnRmruy/O40tj3yn3u7cYgiPpwnd+FIKaseyDKnjU9DthzyY4q0+SHs7frs+s3JtodNhB7kFz4oTDlO79DVCrFZFnLiiYsvjRCQsyeAalclgVGOGJsjKJnqEOCrtXzV7D+8e9YkUB/c4JMqCfLjvQPfc8kxj2Fq+uw4l2Svdy/IjJySlbc8ctnz2iSNS+N2y0L5CcvZTgbtGglhHwJY5z7DjJ5cukq1isPQkIj1FPnVlvf+Ky5XVZeZlQEyQgCgEh0lEn/MTAsxAsHrCzrT9KuENQidzEkXQFkdlnbBTDAOTpAWBeLpZUMwq5COndiK9XSK1jMb7H4ZEKOWkjp2bfn8YIoYN+9wQX0UsROUpdRq9gpedr6jU2VlOkPdqlVTbulaAMc0Ro1lMurDcxssGijetKQJB8Bx8wyFoMkwwB3XI6wd3bYGYqwHAcJCBeHQ73500gBhztSV0Z2AD3nbIvN7NlVwG3ldBM6qBSeQrGrsfYIgg8Kz03Xt8SeBKJctsGuqzb1oNLjlZvrN8nkmGkGyC5rsl4rb2i/OOritNh71XV0ymLQizL+Py4os3h4dpD0x1vlCo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA1PR11MB6613.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261026140227099003)(261021135927099003)(261022105027099003)(261028144727099003)(261022075727099003)(261009223027099003)(261102123227099003)(261026121527099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?U2dzTHpObndFWXRNOHZ6TFlQUnRxTEZtSHoyeHIweHdoZGJ4RlNwTWVHZXA0?=
 =?utf-8?B?YlZUbm0vM3A1ZXRLSHh6MWxUVDQ1VVIwMFVPQjlPaG5WbFFSNDI5bmpCTFFq?=
 =?utf-8?B?MUtHS2NzVE1yTlVSNExRVTlVd1RqazZhSjdCVFFwV0Q5d1Z0WEx4OFpiODFW?=
 =?utf-8?B?QkdjWWpIbGt1eFZoam95dGt4ekQ5Z2NDYnBVVXYvZHlRYlNJd1kwdzcwY3Fv?=
 =?utf-8?B?am1XYzlnTTZnUlRSaWxUWTd4S1ZxTUNoa3M2WFNvc0FNMGIrS1NXNHd0R3I4?=
 =?utf-8?B?UEZkMHJLZ2N1RFFLVTNTYjMxTk1oRFFwbWJSUnY5K295M0liaDR0K0lxNVJr?=
 =?utf-8?B?bnR1Y1AvTFZoVUVhOGMyTU5SNDFhSFM5UlE4Q1BMZDE0ajI2VThOVExINm1x?=
 =?utf-8?B?VlFVdGFMNWZYSzVieU4yQkVlUk1yOE8rUlZxRUYybFVSdG1HOVQxYk1kSFM3?=
 =?utf-8?B?aXlHN1JVbFNTaTRmbXhXVWhCOCtQYmpIekljbUxnV0tLZDNRclVtMVFwUW5N?=
 =?utf-8?B?U2d2dFBHS1U5bnBieis3ZWVvNkNLZEtib05FdjVpa28rdHNMTjZlRDNxMGtN?=
 =?utf-8?B?QmdmSFg0N0RBSEt3WDdFY0I3NVRtNGF6Vm11NzRNN0tKZEoyaTJWRG4yTndq?=
 =?utf-8?B?c1BCVjI0b3hEc1E0dmVDS2pwSUwybE9vNzV6QWUzM0dzNU5VSnRZMkdRK3N2?=
 =?utf-8?B?ZWl6T3N5OURXa3BBeUNPbHVtSmdoOXhyRUEvZDEyZFlBZjhjenhZcWhtVDZE?=
 =?utf-8?B?VmNMUTZRM3hxWGtSNVdBR3l3ZXlZVjZvcFUvT3poR3JlT1JzTXlydWhGaFdn?=
 =?utf-8?B?eXdaZHRKR21oOXNuYnd3UG1vMUNrSjl5RHRBNThNd09QR3krWDdqbVpReVpl?=
 =?utf-8?B?Nzk5bldnSm1ad2daVm5rLy9FT0FFcU1DUklsSTRnQ1QySHpMNmFBUWVuT29M?=
 =?utf-8?B?ZStxeDJTWlBRRktVR0dFSXJLdmFKWEhiL3Nnb3c2OXluZ2hFdFU0akVycEtE?=
 =?utf-8?B?cjkzYm9uSEZheVl3aDk0TjN2N05iUmhVc1RNYWJxdnVib0JpZXBESkNjSkZ4?=
 =?utf-8?B?SHVNWjdGWWZjbDlQVStKZ2dSYUpNVHYrRHVJZy9pRnNtekhYcC9jZVJNSUhh?=
 =?utf-8?B?NnRaUGF3bzFrTmVYcG9OVEtxVHliUkJFYlZIeWYvR0FMem1rL1cwTGlIRWRo?=
 =?utf-8?B?YTZUZ0d1cm9UREMzdW5mQkRMTVJTbFV5VkhXTTlxUHlRb2JMOGV6SzREWGZB?=
 =?utf-8?B?TExCbTRWM09xd2QxdlRxdWhBTlpzenNUQlBUVlg1WFRqdkFVK2hVbGI0aTFZ?=
 =?utf-8?B?NlBMWFZIWWtKMTVqaTRQeFN5eEVWWS93SlU3Q0U5L0Z2Zy9mY3orNENaMkZ3?=
 =?utf-8?B?VFk5cEJEb3NWejBRUmNUbmkwRlJpakkydXRVd0I4QXdvYmhzRFNudkNzNkhD?=
 =?utf-8?B?WWxNcTE4N0czQ0gwWVRvNEFjYUY2M2liYlhEUnBNVGhraFlybHcwTUo4VmJR?=
 =?utf-8?B?WkZrNEtOUURQZ3BibmNtaXh1MkZQSDdNK0ZWc3NER2ZPVjYzT3h3U1pTSDZF?=
 =?utf-8?B?Yk9lenJ0SWdIbTl0cGUyU21qcnp5eldVQ3N2ZldoQk13aUFGYzJtR3BUZmJL?=
 =?utf-8?B?MTVSMDJvK2xjNk1DM09rdUkyTmtRT0RIT2lzTXNJMisvellFWGovcGxvb2tI?=
 =?utf-8?B?UU1FN1ZmRnRMMXpKdWhrVjhpMEZMMHdNWEd5cjZLQWpUT2tzdStuOGNwMmRl?=
 =?utf-8?B?WThZb0d3RXdxeGtmWUVTSUREelJlek1hUXp2cVBNTHNKWVM1cXVYbjAyR3VB?=
 =?utf-8?B?UFBjRERUQzdWcGVVSVVMaks4SXhON0huQ3lYeW1aWXlDUjN2bXhEdEcvUk01?=
 =?utf-8?B?RjdjOTJUZmR5QXFWYzhSd0krRDc5Slo3U1lWNTZUS3VZdjFOdHFlYitSSVVC?=
 =?utf-8?B?d01vZjdDRnNsUWpuZjNlbnNVemJ1M3kzWk9nc1lVdEwzcDhmaEE2RHRycDVp?=
 =?utf-8?B?VEQ5eU1yK1hUWkVpd1JNeDFwbDl3MXlHTUZaT3pJc1NXcDZ5MWNEcUNIdmY1?=
 =?utf-8?B?TGFBRUREdHBhSlpOaVNOL2NnOVR5czNWMTNnLzBZY1RHazdHbkMxT3lSeEE3?=
 =?utf-8?B?dStHNm5mVTI0eXhLaThUV2JsQ2xwVEVXdnB4VElENjV1aUlBU1FDY3VBK0tp?=
 =?utf-8?B?QzdqTkdRNzFHNExGT3RqeUhQampuZzlzSmRZUGRYNnBQbWZMTWUvOWdVb2o1?=
 =?utf-8?B?d0VocUNSelgrZnMvcTlYdjMzZ2p6MXQ3QXQ1T2ViMit5aFFpcGtEVmlkdk1n?=
 =?utf-8?B?WUFPYk94V2ZQTzJyZE8zQ0ROTDg0NS9qdjFvTnZvNThuaWtkL1dzUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: nFyoUUgnMQis2kN3wzUVrBrvBGeUkzQXnC8W/yKyn0A0ANVUqvJ+TlT+9BRBUuCCxeAKL6Ifa6FMdk7NDI9VSQqljXtuyCUp7YLM9MisYZWw7Md235BPEfaolMmd45Xv8YaIrPflFZJhwuNw4TXOgFiv88phLo8Pc6Yy/gEZOjBs5R1taUvns9+tx0sIUDToUq+sfRiZ4IarMfCOHbGeocipZf7n1wxIACjcVr+ZWvHQ+G8JMV7isr3aiMZ5kvEOtT/rFwZoSFrZvB8Sq/Lk05zVTqREKx7BoITlS2CFSzJqSsCfSzkwbYs4i1/zxth5VywXDaO1jP96PmJOSnTMzA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA1PR11MB6613.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e857c9b-1aeb-41a0-81c2-08df601eeeb9
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 11:30:07.9121 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VTvSTyJFZGIoR2cXaCmQyxUMWtqSO/Tkp+AZaGUxTFnR733TbdbDLMWYYE7y44DXc0FZ4uPJAAjBP+bk/IYpaP3rb4BRqzreHYVf4HBhXa4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8604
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IERhbWllbiBDbGFpc3NlIDxk
LmNsYWlzc2VAY3JpdGVvLmNvbT4NCj4gU2VudDogTW9uZGF5LCBEZWNlbWJlciAyMSwgMjAyNiA2
OjAxIFBNDQo+IFRvOiBpbnRlbC13aXJlZC1sYW5AbGlzdHMub3N1b3NsLm9yZzsgTmd1eWVuLCBB
bnRob255IEwNCj4gPGFudGhvbnkubC5uZ3V5ZW5AaW50ZWwuY29tPjsgS2l0c3plbCwgUHJ6ZW15
c2xhdw0KPiA8cHJ6ZW15c2xhdy5raXRzemVsQGludGVsLmNvbT4NCj4gQ2M6IG5ldGRldkB2Z2Vy
Lmtlcm5lbC5vcmc7IG1pY2hhbC5zd2lhdGtvd3NraUBsaW51eC5pbnRlbC5jb207IExva3Rpb25v
diwNCj4gQWxla3NhbmRyIDxhbGVrc2FuZHIubG9rdGlvbm92QGludGVsLmNvbT47IEtlbGxlciwg
SmFjb2IgRQ0KPiA8amFjb2IuZS5rZWxsZXJAaW50ZWwuY29tPjsgTG9iYWtpbiwgQWxla3NhbmRl
cg0KPiA8YWxla3NhbmRlci5sb2Jha2luQGludGVsLmNvbT47IEZpamFsa293c2tpLCBNYWNpZWoN
Cj4gPG1hY2llai5maWphbGtvd3NraUBpbnRlbC5jb20+OyBhbmRyZXcrbmV0ZGV2QGx1bm4uY2g7
DQo+IGRhdmVtQGRhdmVtbG9mdC5uZXQ7IGVkdW1hemV0QGtlcm5lbC5vcmc7IGt1YmFAa2VybmVs
Lm9yZzsNCj4gcGFiZW5pQHJlZGhhdC5jb207IERhbWllbiBDbGFpc3NlIDxkLmNsYWlzc2VAY3Jp
dGVvLmNvbT47DQo+IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcNCj4gU3ViamVjdDogW1BBVENIIGl3
bC1uZXRdIGljZTogZml4IE1TSS1YIG1heCBjYXBwZWQgYnkgdGhlIGRlZmF1bHQgcXVldWUgY291
bnQNCj4gDQo+IENvbW1pdCBlZTEzYWExYTJjNWEgKCJpY2U6IHVzZSBuZXRpZl9nZXRfbnVtX2Rl
ZmF1bHRfcnNzX3F1ZXVlcygpIikNCj4gbG93ZXJlZCB0aGUgZGVmYXVsdCBudW1iZXIgb2YgcXVl
dWVzIHRvDQo+IG5ldGlmX2dldF9udW1fZGVmYXVsdF9yc3NfcXVldWVzKCksIGkuZS4gaGFsZiB0
aGUgbnVtYmVyIG9mIHBoeXNpY2FsIGNvcmVzLiBJdHMNCj4gY2hhbmdlbG9nIHN0YXRlcyB0aGF0
IGV0aHRvb2wgY2FuIHN0aWxsIHJhaXNlIHRoZSBudW1iZXIgb2YgcXVldWVzIHVwIHRvDQo+IG51
bV9vbmxpbmVfY3B1cygpLg0KPiANCj4gSG93ZXZlciwgdGhhdCBjb21taXQgYWxzbyBjaGFuZ2Vk
IGljZV9nZXRfZGVmYXVsdF9tc2l4X2Ftb3VudCgpLCB3aGljaCBkb2VzDQo+IG5vdCBjb21wdXRl
IGEgZGVmYXVsdCBidXQgcGYtPm1zaXgubWF4OiB0aGUgc2l6ZSBvZiB0aGUgUEYgaXJxIHRyYWNr
ZXIsIGZyb20gd2hpY2gNCj4gdGhlIG5ldGRldiBxdWV1ZSB2ZWN0b3JzLCB0aGUgb3RoZXIgUEYg
aW50ZXJydXB0cyBhbmQgdGhlIFJETUEgdmVjdG9ycyBhcmUgYWxsDQo+IGFsbG9jYXRlZC4gVGhp
cyBjYXVzZWQgdHdvIHJlZ3Jlc3Npb25zOg0KPiANCj4gLSBldGh0b29sIC1MIHN0aWxsIGFjY2Vw
dHMgdXAgdG8gbnVtX29ubGluZV9jcHVzKCkgY2hhbm5lbHMsIGJ1dA0KPiAgIGljZV92c2lfYWxs
b2NfcV92ZWN0b3JzKCkgcnVucyBvdXQgb2YgdHJhY2tlciBlbnRyaWVzIGFuZCBzaWxlbnRseQ0K
PiAgIHNocmlua3MgbnVtX3FfdmVjdG9ycywgbG9nZ2luZyBvbmx5IGF0IGluZm8gbGV2ZWwuIFNl
dmVyYWwgcXVldWUNCj4gICBwYWlycyB0aGVuIHNoYXJlIG9uZSBpbnRlcnJ1cHQuIE9uIGEgMzIt
Y29yZS82NC10aHJlYWQgaG9zdCwgb25seQ0KPiAgIDE2IHF1ZXVlIHZlY3RvcnMgYXJlIGFsbG9j
YXRlZCBhZnRlciAiZXRodG9vbCAtTCA8ZGV2PiBjb21iaW5lZCAyOCIuDQo+IA0KPiAtIGlyZG1h
IHJlcXVlc3RzIG51bV9vbmxpbmVfY3B1cygpICsgMSB2ZWN0b3JzIGFuZCBrZWVwcyB3aGF0ZXZl
ciBpdA0KPiAgIGdldHMsIHNvIGl0cyBidWRnZXQgZHJvcHBlZCBmcm9tIGFib3V0IG51bV9vbmxp
bmVfY3B1cygpICsgMSB0byBhYm91dA0KPiAgIG5ldGlmX2dldF9udW1fZGVmYXVsdF9yc3NfcXVl
dWVzKCkgKyAxIHZlY3RvcnMsIGFuZCB3aXRoIGl0IHRoZQ0KPiAgIG51bWJlciBvZiBSRE1BIGNv
bXBsZXRpb24gZXZlbnQgcXVldWVzLg0KPiANCj4gQ29tbWl0IGM3ZmNkMjY5ZTFlMCAoImljZTog
c2V0IG1heCBxdWV1ZXMgaW4gYWxsb2NfZXRoZXJkZXZfbXFzKCkiKSBhbHJlYWR5DQo+IGZpeGVk
IGEgc2ltaWxhciBkZWZlY3QgZnJvbSB0aGUgc2FtZSBjb21taXQ6IHRoZSBuZXRkZXYgd2FzIGFs
bG9jYXRlZCB3aXRoIHRoZQ0KPiBkZWZhdWx0IG51bWJlciBvZiBxdWV1ZXMgaW5zdGVhZCBvZiB0
aGUgbWF4aW11bSwgYW5kIHJhaXNpbmcgdGhlIG51bWJlciBvZg0KPiBjaGFubmVscyB3aXRoIGV0
aHRvb2wgLUwgY3Jhc2hlZC4NCj4gDQo+IFNpemUgcGYtPm1zaXgubWF4IGZyb20gbnVtX29ubGlu
ZV9jcHVzKCkgYWdhaW4uIFRoZSBkZWZhdWx0IG51bWJlciBvZiBxdWV1ZXMNCj4gaXMgdW5jaGFu
Z2VkLiBXaXRoIGR5bmFtaWMgTVNJLVggYWxsb2NhdGlvbiwgb25seSBwZi0+bXNpeC5taW4gdmVj
dG9ycyBhcmUNCj4gYWxsb2NhdGVkIGF0IHByb2JlIGFuZCB0aGUgb3RoZXJzIG9ubHkgd2hlbiBx
dWV1ZXMgYXJlIGFkZGVkLiBXaXRob3V0IGl0LCBwZi0NCj4gPm1zaXgubWF4IHZlY3RvcnMgYXJl
IGFsbG9jYXRlZCBhdCBwcm9iZSwgYXMgdGhleSB3ZXJlIGJlZm9yZSB0aGF0IGNoYW5nZS4NCj4g
DQo+IEFsc28gcmVuYW1lIGljZV9nZXRfZGVmYXVsdF9tc2l4X2Ftb3VudCgpIHRvIGljZV9nZXRf
bWF4X21zaXhfYW1vdW50KCkgZm9yDQo+IGNsYXJpdHksIGFzIGl0IGlzIG9ubHkgdXNlZCB0byBj
b21wdXRlIHBmLT5tc2l4Lm1heC4NCj4gDQo+IFRoZSBxdWV1ZSB2ZWN0b3IgaXNzdWUgd2FzIGZv
dW5kIG9uIGEgbWFjaGluZSBpbiByZWFsIHVzZTogd2l0aCAyOCBxdWV1ZXMsIHdlDQo+IG9ic2Vy
dmVkIG9ubHkgMTYgSVJRIHZlY3RvcnMsIGFuZCB0aGUga2VybmVsIGxvZ2dlZDoNCj4gDQo+ICAg
aWNlIDAwMDA6NDU6MDAuMDogRmFpbGVkIHRvIGFsbG9jYXRlIDI4IHFfdmVjdG9ycyBmb3IgVlNJ
IDYsIG5ldyB2YWx1ZSAxNg0KPiANCj4gVGhlIFJETUEgaW1wYWN0IHdhcyBmb3VuZCBieSBjb2Rl
IGluc3BlY3Rpb24gb25seS4gVGhlIGZpeCBoYXMgYmVlbiB0ZXN0ZWQgb24NCj4gYW4gRTgxMCBO
SUM6IDI4IElSUSB2ZWN0b3JzIGFyZSBhbGxvY2F0ZWQgYW5kIHRoZSBtZXNzYWdlIGFib3ZlIGlz
IG5vIGxvbmdlcg0KPiBsb2dnZWQuDQo+IA0KPiBGaXhlczogZWUxM2FhMWEyYzVhICgiaWNlOiB1
c2UgbmV0aWZfZ2V0X251bV9kZWZhdWx0X3Jzc19xdWV1ZXMoKSIpDQo+IENjOiBzdGFibGVAdmdl
ci5rZXJuZWwub3JnDQo+IFNpZ25lZC1vZmYtYnk6IERhbWllbiBDbGFpc3NlIDxkLmNsYWlzc2VA
Y3JpdGVvLmNvbT4NCj4gLS0tDQo+ICBkcml2ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pY2UvaWNl
X2lycS5jIHwgOCArKysrLS0tLQ0KPiAgMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwg
NCBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL25ldC9ldGhlcm5ldC9p
bnRlbC9pY2UvaWNlX2lycS5jDQo+IGIvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWNlL2lj
ZV9pcnEuYw0KPiBpbmRleCBjZDU5NTc5NTY4YjcuLmZiNDhkMzI2ZGM2OSAxMDA2NDQNCj4gLS0t
IGEvZHJpdmVycy9uZXQvZXRoZXJuZXQvaW50ZWwvaWNlL2ljZV9pcnEuYw0KPiArKysgYi9kcml2
ZXJzL25ldC9ldGhlcm5ldC9pbnRlbC9pY2UvaWNlX2lycS5jDQo+IEBAIC0xMDQsMTEgKzEwNCwx
MSBAQCBzdGF0aWMgc3RydWN0IGljZV9pcnFfZW50cnkgKmljZV9nZXRfaXJxX3JlcyhzdHJ1Y3QN
Cj4gaWNlX3BmICpwZiwgIH0NCj4gDQo+ICAjZGVmaW5lIElDRV9SRE1BX0FFUV9NU0lYIDENCj4g
LXN0YXRpYyBpbnQgaWNlX2dldF9kZWZhdWx0X21zaXhfYW1vdW50KHN0cnVjdCBpY2VfcGYgKnBm
KQ0KPiArc3RhdGljIGludCBpY2VfZ2V0X21heF9tc2l4X2Ftb3VudChzdHJ1Y3QgaWNlX3BmICpw
ZikNCj4gIHsNCj4gLQlyZXR1cm4gSUNFX01JTl9MQU5fT0lDUl9NU0lYICsgbmV0aWZfZ2V0X251
bV9kZWZhdWx0X3Jzc19xdWV1ZXMoKQ0KPiArDQo+ICsJcmV0dXJuIElDRV9NSU5fTEFOX09JQ1Jf
TVNJWCArIG51bV9vbmxpbmVfY3B1cygpICsNCj4gIAkgICAgICAgKHRlc3RfYml0KElDRV9GTEFH
X0ZEX0VOQSwgcGYtPmZsYWdzKSA/IElDRV9GRElSX01TSVggOiAwKSArDQo+IC0JICAgICAgIChp
Y2VfaXNfcmRtYV9lbmEocGYpID8gbmV0aWZfZ2V0X251bV9kZWZhdWx0X3Jzc19xdWV1ZXMoKSAr
DQo+ICsJICAgICAgIChpY2VfaXNfcmRtYV9lbmEocGYpID8gbnVtX29ubGluZV9jcHVzKCkgKw0K
PiAgCQkJCSAgICAgIElDRV9SRE1BX0FFUV9NU0lYIDogMCk7DQoNClRoYW5rIHlvdSBmb3IgeW91
ciBjb250cmlidXRpb24sIERhbWllbi4NCg0KV2l0aCB0aGlzIGNoYW5nZSwgcGYtPm1zaXgubWF4
IGdyb3dzIGF0IHRoZSBleHBlbnNlIG9mIHRoZSBWRiB2ZWN0b3INCnBvb2w6IGljZV9pbml0X2lu
dGVycnVwdF9zY2hlbWUoKSBzZXRzIHBmLT5tc2l4LnJlc3QgdG8NCnRvdGFsX3ZlY3RvcnMgLSBw
Zi0+bXNpeC5tYXguIFRoaXMgYXBwbGllcyBldmVuIHdoZW4gZHluYW1pYyBNU0ktWA0KYWxsb2Nh
dGlvbiBpcyBzdXBwb3J0ZWQsIGJlY2F1c2UgdGhlIFBGIGFuZCBWRiBpbmRleCByYW5nZXMgYXJl
DQpwYXJ0aXRpb25lZCBhdCBpbml0aWFsaXphdGlvbi4NCg0KT24gYSBzeXN0ZW0gd2hlcmUgdGhl
IG5ldyBQRiBtYXhpbXVtIHJlYWNoZXMgdG90YWxfdmVjdG9ycywgbm8gdmVjdG9ycw0KcmVtYWlu
IGZvciBWRnMsIGFuZCBlbmFibGluZyBTUi1JT1YgZmFpbHMgd2l0aCAtRU5PU1BDLiBUaGUgb3Jp
Z2luYWwNCmNvbW1pdCBzcGVjaWZpY2FsbHkgYWltZWQgdG8gcHJlc2VydmUgcmVzb3VyY2VzIGZv
ciBTUi1JT1Ygb24gaGlnaC1jb3JlDQpzeXN0ZW1zLg0KDQpDb3VsZCB5b3UgdGVzdCBTUi1JT1Yg
d2l0aCB0aGlzIGNoYW5nZSBhbmQgZXhwbGFpbiBob3cgdGhlIGZpeCBhdm9pZHMNCnJlaW50cm9k
dWNpbmcgdGhhdCByZWdyZXNzaW9uPw0KDQo+ICB9DQo+IA0KPiBAQCAtMTM4LDcgKzEzOCw3IEBA
IGludCBpY2VfaW5pdF9pbnRlcnJ1cHRfc2NoZW1lKHN0cnVjdCBpY2VfcGYgKnBmKQ0KPiANCj4g
IAlpZiAoIXBmLT5tc2l4Lm1heCkNCj4gIAkJcGYtPm1zaXgubWF4ID0gbWluKHRvdGFsX3ZlY3Rv
cnMsDQo+IC0JCQkJICAgaWNlX2dldF9kZWZhdWx0X21zaXhfYW1vdW50KHBmKSk7DQo+ICsJCQkJ
ICAgaWNlX2dldF9tYXhfbXNpeF9hbW91bnQocGYpKTsNCj4gDQo+ICAJcGYtPm1zaXgudG90YWwg
PSB0b3RhbF92ZWN0b3JzOw0KPiAgCXBmLT5tc2l4LnJlc3QgPSB0b3RhbF92ZWN0b3JzIC0gcGYt
Pm1zaXgubWF4Ow0KDQo=
