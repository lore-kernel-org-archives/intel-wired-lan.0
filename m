Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7B1606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 11:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=p+gJUa1p;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MnlqzccF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C8CF180EA0;
	Thu, 10 Dec 2026 11:36:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hxsRZMHvJ-Fq; Thu, 10 Dec 2026 11:36:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 18A8681221
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796902571;
	b=C+Vswwsihj1qGns6NojL4rzx+83mFl0ErQ0wbeLTdWRJlf/28iR+rGpYC7joYu46wNZ0
	 P0EzLA7XJo21hwU4WlEDrFe/AFR6lEZ+hP4VMjc7UboTBU2DydUb5PEwRXtfHBXH192nE
	 OBPKQ/aJ1yrTF6bSKBa0UJZH4vk/6L1wAgWIXDS3EcS/1kL5fGxvMDI4hKr7uERC6wlId
	 JzuDXTIL3ajOCL/NAKqz3F7jSj5yLGPTIhhC3KdAfTOhDKhAuDCP4sl5G3erVnyq/0mm8
	 VS6JQqLmLcDFiHOF5P713u6B6A9N786lRnJXT3VfqUyqrkzRjNjlslc3OU8V0vkFbuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796902571;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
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
	bh=HmgQOQP+DCC+6S8ZzVg4o+Kg/eRnAEYVQd7weF9jq1M=;
	b=Wc+NVzm9+2qqKPTFLpr9lPDh4AuTq64/319i0W3oCYFOf2/xf9mWyNYpwCYA77RWC+8N
	 MHrrot/Gqqs0EEfzounOt5Ofb9rEPBoQaIwYJ6JUOVLa0jT/n7IPrlMPZrNKwi1gR6qqD
	 12OLZJULZleTrH5cK80WXt9cczF+aqcilHpsxBuKXrc+vKuhBau7+jnjt1UpDqHpmi+Qy
	 ME+kug5E1O7a6FzsT/tRFYTFT4oVPZLBeCwVfpk7RDrpdWHJ/0ScbP3q/vDByAyeTl1GE
	 ufHQUaetxjbyyvLamsHvAHRYh+ReLYFJ8yfb2no0TbvYAgPQUlL2O18ZKP7kySvxTag==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796902571;
	bh=HmgQOQP+DCC+6S8ZzVg4o+Kg/eRnAEYVQd7weF9jq1M=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=p+gJUa1pP+xGGMR99gXtk1PxXKQWVbTK5rgzWzq4Q8a0Mt9StgfcikNgxPXTRL6n0
	 G0b/RcSgbCGFT7X2HQepBYSGseOpG8cHkcs0aC6fYW5QuqERVq+dzIvvyDCBRPOORf
	 M0k3lvjmMZO7dgDAsBIBoeXqutBYnpt/RW4QXkm/Csdw8qYMyQ9dICdzt4Fs4uF2/S
	 CI1C+i4KKIRp5xGb5fcfM8Wt6tCNuoqH7rmX8g5yThysuJGfw71gdXJ3q+/B5Evm71
	 MpOh0TU7PZoxCb+h0PvXMh65XoHZq7WtuVmNzdMn4a6LTJ9IT/219qLfXuoiSJRv/5
	 JmH2QwRC7CaOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 18A8681221;
	Thu, 10 Dec 2026 11:36:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 32FBB47A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:36:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 24363405D0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:36:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6qKbMIC7z7Qd for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 11:36:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7643A40071
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.4
X-Greylist: delayed 63 seconds by postgrey-1.37 at util1.osuosl.org;
 Thu, 10 Dec 2026 11:36:08 UTC
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=MnlqzccF
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.4;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7643A40071
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796902569; x=1828438569;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=/RxoVX+SsMzS4OumieyQbVzLRPjnwaaUDY2qurgH/8Q=;
 b=MnlqzccFe2g5Bc/YLuaxlAKTUprR15yjkr+DhGvVjBnG1+B/kf/X8dlE
 JLLMByhzQPMp1gXNJAFG9OyTNfZAW1xKysUmgpjRfkWf0z1XvJjvgkPaC
 gTq+vA55ocmoRYjwJFP25ey5DzO6W+sCJZZbWDclo0jxgKv5pujcrN1nY
 RSbqETrYTdt/eomfQc3n0HYNl2XqvzqTlKt8IxFQzO1fBDwD3UJQZkT8H
 p+TELMZLCfcjawAkqc7vxrsH3oeFajdYWmQw5CyHarQ5C9ahNUzyoCtrV
 19itSkgqVpesjwQ5mzYRzovh/iggSMQD6glZIzBRbOYkjS5fVTswzo7oN w==;
X-CSE-ConnectionGUID: q07R4JoxRbyjGExtTEYJoA==
X-CSE-MsgGUID: MSfluVNLQ7mPio23oXftuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="652636"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="652636"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:35:04 -0800
X-CSE-ConnectionGUID: edgqMVEuRxW6elYwDvXfxg==
X-CSE-MsgGUID: JSFIP0opTRGfgeiujGZFdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="7049084"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:35:04 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:35:03 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 03:35:03 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.46) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:35:03 -0800
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by SJ2PR11MB8422.namprd11.prod.outlook.com
 (2603:10b6:a03:542::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 11:34:55 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 11:34:55 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: Matteo Croce <technoboy85@gmail.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Alexei
 Starovoitov" <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, Jesper
 Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
 Mohsin Bashir <mohsin.bashr@gmail.com>, "Nemo D'ACREMONT"
 <nemo.dacremont@dacremont.xyz>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "bpf@vger.kernel.org"
 <bpf@vger.kernel.org>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH net-next v5 5/6] e1000e: add XDP support
Thread-Topic: [PATCH net-next v5 5/6] e1000e: add XDP support
Thread-Index: AQHdhpT+yNf9/xudkkCHYJVR0uAGprdWJ5Nw
Date: Thu, 10 Dec 2026 11:34:55 +0000
Message-ID: <CH3PR11MB566895D02CBE198E439043FF8BE5542@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
 <20261204204400.87468-6-technoboy85@gmail.com>
In-Reply-To: <20261204204400.87468-6-technoboy85@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|SJ2PR11MB8422:EE_
x-ms-office365-filtering-correlation-id: 3d8de7d2-fb42-4904-f5e1-08df56b19cf1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|376014|23010399003|366016|1800799024|4143699003|11063799006|6133799003|261009223027099003|921020|18002099003|22082099003|56012099006|261102123227099003|261021123027099003|261028144727099003|261021121427099003|261022113327099003|261026121527099003|261021130227099003|261022075727099003|261026130827099003|261021135927099003|261022105027099003|261022115727099003|38070700021|261026140227099003|10067099003;
x-microsoft-antispam-message-info: QOTPA9KCvBwSk3sggN533bF/NifTvQaUdIZVuL3oHdJsH+fCGO9a4eVN6ILTpCVaUdFG1N5vt50qC+AMsJrzatkVdkLnu9Q5ku3kjZ7C3RZXb5w8pr64hxN0oSSQlUkmoe3ZNnJUtz79i+e7XEfO9fIykP8m7g9/IZvUCX7MMMZLYoX+deCScuLkaRhtFxU5Th4GvUaG/xu92EWGwQO9LGIUZlfzUqsgnoPgEY307cJo2vzXxqC0NBA6Kd/wm0zaZSFfIuJL1CSOKEHWYl4S0ii4Us679M1DRyhfqJpcNOwf4IV/ehPc5vbEx4XCDiztwDqZUQ6x30PY3cWKwpQWqnrL7S8u9giYdBfc2ZlrK0KH0bKJ0BOPpVD+bizbs0twUjdOjLnUqh1FI8BlOJLI2Cm9EcecQRBwWQ6Pzgv8T5IUVEtyb+Phz7LakALC+KWO1A9bTNr0p5Z71lKaQ2Bn4oOZcE+D0JIys8A5sYoNGJySHDwziLmP9RPzdSOEdCXUaLJoHE+NDBDXoA0zjQSFPAcC+5Ka7VPAEbL5okrHOBEupC1EE439R3X8zvHNqWWCN0Na+qpFDreXB0dunQi2JsF5GDuj6MXXAWDJAih6388LboxK98VTzI7zydUhrml4MHK+siNt4EPG7YMI9X59YLyDr6xD8DKe6AcjpAO1LjDmQn5G0eAJWaJ/Z5ijF69LP8D2gh3iDKLDSQqzmgMjj8XmMd+gA7jPqyRTnedrKYm7qtspoiOyKYcx9Vz2DCRT
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB566895.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021123027099003)(261028144727099003)(261021121427099003)(261022113327099003)(261026121527099003)(261021130227099003)(261022075727099003)(261026130827099003)(261021135927099003)(261022105027099003)(261022115727099003)(38070700021)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?eieNpbdLSuVDdKdHyxPz+rR1RxApT0M0A0DiErs2lCoMALx+OBnJI6h46n7j?=
 =?us-ascii?Q?Ing7OKU0DtBBwAri5pTwKmBR0yioFq05qWJemjKZWPmMsjvQdOmpmni87YPJ?=
 =?us-ascii?Q?Ur43kkdHCypXRSAD2m6uZYTjO6YAJGRKuL09eNaaC7oaKmRdNrwf7et5tQbf?=
 =?us-ascii?Q?NCNTS7fB4UVkAX27CAkVbIJqhaQxmThVxDPYkNP89f4hFcE57OZpUnZMNGrB?=
 =?us-ascii?Q?wXIW/W3AwrH4MfVW8wx5bsc7m2hpCQbxVAoh4sEfj2nhMtHi7P7Uk8EOM+mA?=
 =?us-ascii?Q?qoldRuYWw+YauNJXLB56LLMttTjYB4OxhLEEDAPFHG8GIRe5gURwYhU4EY5g?=
 =?us-ascii?Q?t2oz92mShCktXWQt7dwOdIhCbYB0CKkLcwvYXANu4pMNSOZUGEQEGxC6AbT3?=
 =?us-ascii?Q?GYs80ZA1OcYEj82ElRNfoKQOWZ9l5a6pqImGhFo7vLfiNecNhOi4eYKaX1CX?=
 =?us-ascii?Q?+24o6vRP/OuwzLeNcxszwmD6nQLgiusqcnhZtQ2ailAbK4Ra/hXwRjNbH1X9?=
 =?us-ascii?Q?0vp1BzoDVWAiZyoTKt+GbCAH0hEjiwGYnRfucfmhR6s8vNrO4T0Xj4slBhxS?=
 =?us-ascii?Q?HaE/XP8uI8yn8vUEJ1ZRpuRugrEwnwz5TtJXvZLk1QYcPmHpAJ7FnQxop8pR?=
 =?us-ascii?Q?+YK/71PSfUN7DiFuSxktkL9wLM1pXeplvELEociTmPsHtL9TEl9fP/e+xzth?=
 =?us-ascii?Q?NBKuX+Qq0QS3RWa/OnEghI1OKqsLkr2gSedCAbVDJpTK6DHeVAl2lW8fY8Hv?=
 =?us-ascii?Q?1Bc0lENwVP75YuvvhJ7wvcM+BKjHviiV+6CCv8f+v8wEgKFeaVMMoK+vdNOD?=
 =?us-ascii?Q?NnaGETeQ/r9FPBFcsDeC4O/9vLRQNaeeB+dhtAmcdlz64JdXOYNKEm7U4kEj?=
 =?us-ascii?Q?BhvNrE1CEiCGLTA+4n0uGHJouFVm4BMqmfaFuyz94toqL2SRi1Y89DGnIoT7?=
 =?us-ascii?Q?hKeifi6Vm3IvxtvhWEfKqA8lp8BVP73VQbHaKdFp5gQ1QYlstOg1BDRQicj9?=
 =?us-ascii?Q?5xXzxhekyRkfSsNKjcYmg72M9tg+ycJ6K3XabPq452YH9k1mhuyjYkV3tBvs?=
 =?us-ascii?Q?+iGNgATSTzj4yaOLoTUCrrTSM7/Y/JG35loGoUInOmxKr70JzGni41IStBoM?=
 =?us-ascii?Q?KwYHvr7qmB9+W4rNtfpGunIvw7nZ97gyQt+1BEmTnY2FZjUUKkGVSGvs1cvz?=
 =?us-ascii?Q?VxluxrhUN7j/JxH2rID7/heOykqf3r8gpbfj4wUSB/tatkcv/8s0vSD2lVoZ?=
 =?us-ascii?Q?FEcrN+pUEW8gxHBRCh6gmuXBpI2lDoeQgAW4lxoHYh0kFJSk/fK+wKsEKut5?=
 =?us-ascii?Q?U31/aEzAbhV46XWICTDTzzMtNbKsNsS6oaJaJm1jaVSALEVQRqlC8aLNZA3i?=
 =?us-ascii?Q?MaVOCMmR2wTNWBm9ct1kgwI5UOam4/P6m/Sf/4mxSlcMV+t8RXrcU7HqZupV?=
 =?us-ascii?Q?J6J2EyC5GnwdftSHnCJgCDn8dj+QpcOGXiPQY8CUqul0m7rcESf1rnHVclv8?=
 =?us-ascii?Q?WFfHqnyoJixkuzKorFaNAX8DIDY+z/JsBfBSdaz9EgncSRwfaNT/YX8re6aQ?=
 =?us-ascii?Q?AkAgAtQsFy/h5p5mqmafTL7qiXHDL8EbghiHIrluKjPKWTxPHOkl9hRzvyoB?=
 =?us-ascii?Q?CVbyorL/Xq6aMqeQAWtNqQBV7Vv716KfrZnjhTbIC+OM/kadDxTKeTNP/bvD?=
 =?us-ascii?Q?qlg6Lz2TvvqHQ9B/erptCrxTEn6aBjGyt85dD4qfbTmN2cP0LZe3XoD6vK8V?=
 =?us-ascii?Q?OKdDg2H+ek/mX3QnzDmx+rsIJ/Qvv0k=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: k1/K5uJpnSqR3Db0NawSYSMzXrB3AKyBOsAiqlGLsz/tIOnDeBoUkeJzOwX70zhsLOd+bBtJw4XwLQsVXky/sroO35sEgvr43sKYyh0DZbG9YSacgz/6T46r/Dqoc/Vd3hTkHJ0FmW+Hx9xuUAPQoZzhw7g3Db/azk4YHB3i/+PqmCfR1rXsXf0DQAayoxMsT+ZBrpSezvwU5XmrST+LTXJdzv5TSB/zKb+Q1j7Pb4cYBWV5DJFktVi+2/Y4cEU1Acuop5PkytRR7V/kbw6/QmL+3P2VmeUz0gavL+eynYjQery1cYL2occQiYikn9rwoDI/AlzzXZtLfUrs+uTkOQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d8de7d2-fb42-4904-f5e1-08df56b19cf1
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 11:34:55.1889 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PhKODtpi4SrR9JCF1pdhg9U0dq8lP2686jGyo5eA/p1cos2Eu0vetOti1vDha2s3gwo9TgbGykQ/X9bfogjRe7x64IMLqNK+XK4LNAEN6uw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8422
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Matteo Croce <technoboy85@gmail.com>
> Sent: Monday, December 7, 2026 10:50 PM
> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>;
> David S. Miller <davem@davemloft.net>; Eric Dumazet
> <edumazet@google.com>; Jakub Kicinski <kuba@kernel.org>; Paolo Abeni
> <pabeni@redhat.com>; Alexei Starovoitov <ast@kernel.org>; Daniel
> Borkmann <daniel@iogearbox.net>; Jesper Dangaard Brouer
> <hawk@kernel.org>; John Fastabend <john.fastabend@gmail.com>; Mohsin
> Bashir <mohsin.bashr@gmail.com>; Nemo D'ACREMONT
> <nemo.dacremont@dacremont.xyz>
> Cc: netdev@vger.kernel.org; bpf@vger.kernel.org; intel-wired-
> lan@lists.osuosl.org; linux-kernel@vger.kernel.org
> Subject: [PATCH net-next v5 5/6] e1000e: add XDP support
>=20
> Add support for XDP programs, with the XDP_PASS, XDP_DROP, XDP_ABORTED,
> XDP_TX and XDP_REDIRECT actions, including frames spanning multiple
> buffers.
>=20
> The XDP program runs on the xdp_buff built by the Rx routine. When an
> XDP program is attached or detached, the interface is reset, so that the
> Rx buffers are reallocated with the headroom needed by XDP and mapped
> bidirectionally.
>=20
> As the hardware is always programmed for 2 KB buffers, with jumbo frames
> enabled a frame can span multiple buffers, so XDP programs without frags
> support are only allowed with an MTU up to 1500.
>=20
> The device has a single Tx queue, which is shared with the regular
> transmit path: XDP_TX frames are placed on it with the Tx queue lock
> held, and the tail is updated once at the end of the NAPI poll. The
> buffers are already mapped by the page_pool, and are returned to it on
> Tx completion, which is skipped for XDP frames when polling with a zero
> budget, as page_pool APIs can't be used from netpoll.
>=20
> Signed-off-by: Matteo Croce <technoboy85@gmail.com>
> ---
>  drivers/net/ethernet/intel/e1000e/e1000.h  |   9 +
>  drivers/net/ethernet/intel/e1000e/netdev.c | 315 ++++++++++++++++++++-
>  2 files changed, 319 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/intel/e1000e/e1000.h
> b/drivers/net/ethernet/intel/e1000e/e1000.h
> index 41c96edf1a9c..b11b0bb38d5e 100644
> --- a/drivers/net/ethernet/intel/e1000e/e1000.h
> +++ b/drivers/net/ethernet/intel/e1000e/e1000.h
> @@ -126,18 +126,26 @@ enum e1000_boards {
>  	board_pch_ptp
>  };
>=20

...

>  static const struct net_device_ops e1000e_netdev_ops =3D {
>  	.ndo_open		=3D e1000e_open,
>  	.ndo_stop		=3D e1000e_close,
> @@ -6593,6 +6893,7 @@ static const struct net_device_ops
> e1000e_netdev_ops =3D {
>  	.ndo_poll_controller	=3D e1000_netpoll,
>  #endif
>  	.ndo_set_features	=3D e1000_set_features,
> +	.ndo_bpf		=3D e1000_xdp,
>  	.ndo_fix_features	=3D e1000_fix_features,
>  	.ndo_features_check	=3D passthru_features_check,
>  	.ndo_hwtstamp_get	=3D e1000e_hwtstamp_get,
> @@ -6808,6 +7109,10 @@ static int e1000_probe(struct pci_dev *pdev,
> const struct pci_device_id *ent)
>  	netdev->features |=3D NETIF_F_HIGHDMA;
>  	netdev->vlan_features |=3D NETIF_F_HIGHDMA;
>=20
> +	xdp_set_features_flag(netdev, NETDEV_XDP_ACT_BASIC |
> +			      NETDEV_XDP_ACT_REDIRECT |
> +			      NETDEV_XDP_ACT_RX_SG);
> +
Is NETDEV_XDP_ACT_TX is missing?

>  	/* MTU range: 68 - max_hw_frame_size */
>  	netdev->min_mtu =3D ETH_MIN_MTU;
>  	netdev->max_mtu =3D adapter->max_hw_frame_size -
> --
> 2.56.1

