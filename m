Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB68606A689
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 14:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Yj1K7V0j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wp63m6Al
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E0ECA40DD4;
	Fri,  4 Dec 2026 14:55:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZBCtdES-d8KS; Fri,  4 Dec 2026 14:55:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 472E440DDE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796396152;
	b=WAA7FmFdDniqxkmq5bOGNyEsjSjvsnqoyLMO95BMUEQRt+uqs9XnH/qcE42T7aLhU5Js
	 ld/n83iaQFWWlUG+yI80GX8RcasTNs7HOE6xjjaOMc8DGTOZOFjCMwHkawjROCkNPKTzL
	 +STWUL/LxHte2taXN59THinVmrrFEaSIMuCkP90BI/nS7U+8PfQe7rYcSMOT+tG2frQ9O
	 kQXfcwmCanXIQmy2qL43HBhHzDEDEown4lq9GFqyJBL/WLtquaE2d2eXyQ/3GBUUMCkHB
	 9x/mcOaZGU6k1IHj4qcp2zGLsk6+fon+CD21WIOvez7ea8nqSOnnpPUPNAB8rBLJMPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796396152;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 From:To:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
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
	bh=IH8lhBgT6VZpgrTfFINfemAjYYpGyURVcs7xHy61mCk=;
	b=qLTWDO2Lsk7E3yXM5Rhp+5mfNGl74pz/Tuv6bXUiux01V+xj1IDavocdrVpVU47AHi4z
	 cAksyLCipBbu9pXXOfxECYwEvcEbyiMkVyG/ABnbracfLxdAMbCBzeMnEneMWDeNBXRJm
	 PPQGjBCyb74zWfzYOTtkVg6HKDmPM2V9qBQ0zP52sReXB15oAFzsm2LDbA11mulV+aUJn
	 RuqVsuKrYvgL0slhzz/dG2xsRkYifmbTQsysIwphc5A1rI7TAYFDZDtxYRjS14NkBg4Mv
	 oRkyF35/qhUEakbDyxm0Ayte2yelzkSyh44Y3NOH8xPmCzUF/Ono40k2AUmfqo6HAzQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wp63m6Al;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796396152;
	bh=IH8lhBgT6VZpgrTfFINfemAjYYpGyURVcs7xHy61mCk=;
	h=From:To:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Yj1K7V0jBWTp0+v1MQcEbjjCHre7yRM5zYx6kcLVfyxfW0inwbuWdDNvijjGf+4F9
	 W+Fbb+v9C+7fZAAC4ejOocZqePhhLJmuPmnTgyPu87sw68r7JhUue0mM/jFXg7dgtK
	 QZYqTCaZM5Y/5MG5wq0rvx+SgcM3aD59WElUZtMmxWO9nemH347mYZfhGxV8FFqK4R
	 j4yJXbP7m7ee74FvSEtUU3kxSodclOn9vmx3S+gsTdBQBRztGpYdeafdXx5BT2ns9k
	 bI5PPziQHseSjS9eJKzN/pTDnaHJnpbX78yKaHxn3uboZERHR6vof3YgWChYlBzo+e
	 yowK1QHLSaZVA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 472E440DDE;
	Fri,  4 Dec 2026 14:55:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C1D5932
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:55:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 421C140DDE
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:55:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6sUVnJLXwP7u for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 14:55:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 72A5840DD4
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=Wp63m6Al
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 72A5840DD4
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796396150; x=1827932150;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=IH8lhBgT6VZpgrTfFINfemAjYYpGyURVcs7xHy61mCk=;
 b=Wp63m6AltCv4Kc5O67/YORBdnQsHJC9UROc3MBdBakpikBlNya1Vao8H
 vRhfBmhX3yZ/yg6Q830s0ybUvTDysm1QAGhXTTfesKaPwRyA/w2Eq1POZ
 bFjFlsNakpadKlNOEzFdWPEEBl5mygQfcbQ+JV+NCb2VMw2BEB3MYOarS
 4rKGFStUGTnHmS6VRcXHdSjWuDM0UAaXIzhzq6gS1nBIpOS3qaJV21dqD
 TgTVlFGUO3Zp5JAwV0D5longu5wfUCTTLgfze3mHuycXl4+lcgWyrS44T
 aYOBxnnIwppAXJPIpiR1xlmot63HMv5LxEdPIznkx89o2S5tmyxKFYZ+G g==;
X-CSE-ConnectionGUID: ZaZ5Gk1UQuymhLTAiX/qBw==
X-CSE-MsgGUID: 40QN9GsfQzuWHLoDP3W/rQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5389639"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5389639"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:55:48 -0800
X-CSE-ConnectionGUID: fA2zdHPOSfKZ+p7pJ6V+dQ==
X-CSE-MsgGUID: A6QHbdjrSzqwIr67/RM98Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14350758"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 06:55:47 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:55:47 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 06:55:47 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.53) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 06:55:46 -0800
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by DS4PR11MB666656.namprd11.prod.outlook.com
 (2603:10b6:8:50f::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 14:55:39 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 14:55:39 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: lirongqing <lirongqing@baidu.com>, "Nguyen, Anthony L"
 <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S
 . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Ertman, David
 M" <david.m.ertman@intel.com>, Daniel Machon <daniel.machon@microchip.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Subject: RE: [PATCH, net,
 v2] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Thread-Topic: [PATCH,net,v2] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Thread-Index: AQHdgv5RBAdOBDNNE0OjTAqUHRxbdrdM+P9g
Date: Fri, 4 Dec 2026 14:55:39 +0000
Message-ID: <CH3PR11MB566895D7B470B6F0DD8AF64F13E54A2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261203081338.2175-1-lirongqing@baidu.com>
In-Reply-To: <20261203081338.2175-1-lirongqing@baidu.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|DS4PR11MB666656:EE_
x-ms-office365-filtering-correlation-id: bf04a80c-888f-4498-8885-08df5216a927
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261009223027099003|921020|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021123027099003|261022075727099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: i2tlu0LyAJ1gD860ob0bZYTmC2LsPIimg1c+Zpyq8Ox+4KdPcIc7C74iEMleIuKSC0pcmior2zFnbBltMEC/AFSQekhbbgTmIzG9qja0mbousz3HDfQ0ERegMUJupXe1ky4tXQhQdH0Q/pMw6lk4Kn96N2APgpIkexDCQYRTZdD8avaKu2IBcMJkXngorumT5x+VAXz5jZuIX1eKsLMInOpRo8R34Yg0BiFIc0WthxWvSEWigBNBdRAYRfxDd2ejMXbS4v7lI2h5n0nd7gHOt6aBpUJegpy3EgIhz6khJM48UKPVf9pdxB53p9qtKs/BimUISOckj7L3Hl21cYdF9CNb04ZF+5mu69xRlr8xRvfdO7Q5jT+RlCSIt5J+W6qzVFbNqV6y93hqqUCorOlkF278LovSELx8iaR2e9y50bbOz3AtKTn7pXv8zqN8L5rFsmw2Vu4lpgAiZP5t9cL1mn/Ijzqf5zibYTL6MSQO7EvOU/TSRSSF5o7SdTpVgMGFhzF36qK3CU6pKhfXWf0CpMLX8O9jJud19JkSomOMyIuJCMuaqLR5x58jBdOJo+O7MOBVhwhxNmGV/8uuqCu9FSyX45ZkDwGwEAA0m6KUAy/HXCt5mmJPZoZl43/AOQVkzeGtK5y77EMNT3Uo0/LtA6l4BWAdGMVGEDej6w1PLnmD+DS7ShCy0VidL2F6iPQDgcG1LCeYtgwUKjWVjgRO9dK5DiNIJ2OW3Ie/PH9PW9blN7a+lBhg58B5jc3K19nQ
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB566895.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261009223027099003)(921020)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021123027099003)(261022075727099003)(261021121427099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?nwoB9lXql4OrBmUJ9ogDOJfKBWOHIxkZdUUfa7rmOr4ql/tNci/TSL0LVkP0?=
 =?us-ascii?Q?nEIKCMBN5qnzSyYfniIhWYaRpMeeuEtGqSKtiKhpGKLZ3kl9qGIMQQedZnWv?=
 =?us-ascii?Q?sZ/sGi8oCc+Z/dezmNonH4DeYIU5fhZ0YU6zkQrxrRBmOqM5cAE2q0BXN28S?=
 =?us-ascii?Q?Th4XFOf/O2rKpYtPQNzII3wszYYO4lgorNsviCN7vK+mFN1Plx8inWCY+j6T?=
 =?us-ascii?Q?mFqtIKz+rAZEGsGr2YMr4IeP+AiRzfZ1/7NsuVrSNiFwYVcHThbC7B6jVkNE?=
 =?us-ascii?Q?WT60PPc9+q3CZhSQsqBiE7jZDvcUwogDqwrTbph3ssXx8PgHacrsmpxYooJ5?=
 =?us-ascii?Q?0AKQa/lW6gzr84lrWXmdlhwT5+As1Mi+zxI5l66YDL6KR3m4AChrTiOiU8km?=
 =?us-ascii?Q?YS/1PDEznp/1uR9aPqomkUHHpsA8ZfUkq8PSCYBKHQym3yvCw3e8OTSxptle?=
 =?us-ascii?Q?peOtyqDchadKA5JXvkAK22gey4GOOc3raZAwpcRBudjIvQvqak5yJR+7I2Fr?=
 =?us-ascii?Q?0KNORnVdz9dUOBwTcP2AdLQog6Gp5Mmn73G90HJZgBUHu6uebIkwGruRytAh?=
 =?us-ascii?Q?LFhAA671Epkaz+37u8ZIKtf96hgDI/HxdGiIcdTH+ZVePXIhHWGS4+MQiFWm?=
 =?us-ascii?Q?zWQKbJoOhLrzmi8GEAVyLdN6ex2tRx+YYK2N6S9726wrrFvM3oKfxk2yaX5E?=
 =?us-ascii?Q?BjazKbSM84REgCZ/b9Zx9S6txiS0zWvpxQYdnslfgPDhO4RkQ7K/tx6ZXmQW?=
 =?us-ascii?Q?Qmbm8+ITRHQEqTjglr0jSRFhKBi2eKNQvzwpU6gKa6G35xLv6NV3SuhwxWHV?=
 =?us-ascii?Q?5WWdwo4RjR/Q72A8q4EzgZwHwdivlJ/9EgS27SRV19odUVc4N2xgniG5wzO6?=
 =?us-ascii?Q?NSEeTufbBiRUW4R1CIBxn13H/Np+Xmm2ZsnT02m2pPeKuKFa0BwVoAe6KAUa?=
 =?us-ascii?Q?rs/Yju0Zs5Ude/skCZJqgO/Q6gKn6CMtk1uApYYad9SjAhS/yZ0JSRDXjEEE?=
 =?us-ascii?Q?VRA7gW49MMRX/bKKhesmr6NZpNuiap+dRN2NU6LphapvfBYd5263bMGHhQwn?=
 =?us-ascii?Q?92oY14dIUZDraaTonr7mZMantRtT5iHtHujnqcUsKyuDF2Px9J+cubeIslWR?=
 =?us-ascii?Q?/wChSfYAyD+SOTXY65n6GzX1DOrGwMe6TZ4r0qDGXwIRSa2cuAw84a8H+m6a?=
 =?us-ascii?Q?KXabgZI7MkqIpc7iRSFll+GMI7ZltMvsOB6P7vnZeiJhURXX16GDk8pgI1Yp?=
 =?us-ascii?Q?E2gvaBfRYvKQ+w+kh0cPlN6o9TTb6sRCkH/PoXXB3/Czs+EuVl9fEUgXIW6l?=
 =?us-ascii?Q?C+2luUlpWFK4IehI3OGrkDeq8sEc8AZEL6RREUt+gEAhEIt05DoLQjHROvPS?=
 =?us-ascii?Q?pqtzC4KpbTYoGSxPys5fvi781vbiYXK1xSPBScNgklUyF0IlL9sC6YZ31/Ay?=
 =?us-ascii?Q?lXfnLJ8NRmKnafGctUdaYPWk5M7aIq6jkfB+o0EAR/damAZiCzbN9q132AKU?=
 =?us-ascii?Q?ZzJpa46et8GTKeCTcjUzzbRpt4HbLrz95mXiJw8/ChOfzZ/BDoqbuTNmj+MF?=
 =?us-ascii?Q?3zmQ+VBtU3z/189PLQ9eeQVBlzz0Gvzc/svphqwnC7P4MGidTJ5jNSFUE9y2?=
 =?us-ascii?Q?8s0ue3gpekq7bAGom+uxTtwOumb98vTJazWtKRjd4Ka0I0Zr9ivuxxyC9IFT?=
 =?us-ascii?Q?rwVX+u3pKV5rQ9ynGX9XqgPd7XlOaOhBBjqT6OMIWH7/RsF39mXp+2iA8g7t?=
 =?us-ascii?Q?a77JLl9E5Q=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: oIVp6HxfWCrWSeXPYm3xo8BqHri4JiTO3eP7nkK/B4+sqtVOF/VmG71FVF7tp2+0tXT+8g16/jOYY7QMoOhOI+FoX3/fTK91KyabFwrmH06uiNlfIShOoesFMcu5WSYt2JdJmZpRSuWUqWQX5qKwa63d3RRnrzjqM4Ih9XHRt/2b+R820XDwHvYKrRtALKpQngnCFceetA8R1uxDqKN/LTRutgTC0DVi4PeYmAWmgqtwRZFGXkh6kDNMLZqG9qvcwBM0v2LB1su6bcrHdN+oEYxn7l//c0rYa8kRV+kWvlSlzDECCSKXbaBpqDrLY81PlFhXJdgBG+tu3OAZFdIntA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf04a80c-888f-4498-8885-08df5216a927
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 14:55:39.0334 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: eqJnODUfRByDeeMQ86VjuHp4DJ5mPT5OT2jSSVydYFVOp/jknVRzfrA7W+eNYPm3nC7rjDikDgG7ggWsrIBQ7xulBTuZfIB4yeCwVLHXtVs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB666656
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: lirongqing <lirongqing@baidu.com>
> Sent: Thursday, December 3, 2026 9:14 AM
> To: Nguyen, Anthony L <anthony.l.nguyen@intel.com>; Kitszel, Przemyslaw
> <przemyslaw.kitszel@intel.com>; Andrew Lunn <andrew+netdev@lunn.ch>;
> David S . Miller <davem@davemloft.net>; Eric Dumazet
> <edumazet@kernel.org>; Jakub Kicinski <kuba@kernel.org>; Paolo Abeni
> <pabeni@redhat.com>; Ertman, David M <david.m.ertman@intel.com>; Daniel
> Machon <daniel.machon@microchip.com>; intel-wired-lan@lists.osuosl.org;
> netdev@vger.kernel.org
> Cc: Li RongQing <lirongqing@baidu.com>
> Subject: [PATCH,net,v2] ice: Fix uninitialized ndlist in
> ice_lag_rebuild()
>=20
> From: Li RongQing <lirongqing@baidu.com>
>=20
> ice_lag_rebuild() only populates ndlist on the non-primary path, yet it
> unconditionally passes ndlist to ice_lag_destroy_netdev_list() on exit.
> When rebuilding on a primary interface, ndlist.node is never initialized
> and the cleanup path walks uninitialized stack memory, passing bogus
> pointers to kfree().
>=20
> Keep ndlist local to the block that actually needs it and build, use and
> destroy it there. This removes the need to initialize a list head that
> the primary path never touches.
>=20
> Found by code review and compile-tested only
>=20
> Fixes: 3579aa86fb40 ("ice: update reset path for SRIOV LAG support")
> Signed-off-by: Li RongQing <lirongqing@baidu.com>
> ---
> Diff with v1: move ndlist to the needed block
>=20
>  drivers/net/ethernet/intel/ice/ice_lag.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/intel/ice/ice_lag.c
> b/drivers/net/ethernet/intel/ice/ice_lag.c
> index 08a17de..8f78380 100644
> --- a/drivers/net/ethernet/intel/ice/ice_lag.c
> +++ b/drivers/net/ethernet/intel/ice/ice_lag.c
> @@ -2699,7 +2699,6 @@ void ice_deinit_lag(struct ice_pf *pf)
>   */
>  void ice_lag_rebuild(struct ice_pf *pf)  {
> -	struct ice_lag_netdev_list ndlist;
>  	struct ice_lag *lag, *prim_lag;
>  	u8 act_port, loc_port;
>=20
> @@ -2712,8 +2711,11 @@ void ice_lag_rebuild(struct ice_pf *pf)
>  	if (lag->primary) {
>  		prim_lag =3D lag;
>  	} else {
> +		struct ice_lag_netdev_list ndlist;
> +
>  		ice_lag_build_netdev_list(lag, &ndlist);
>  		prim_lag =3D ice_lag_find_primary(lag);
> +		ice_lag_destroy_netdev_list(lag, &ndlist);
>  	}
>=20
>  	if (!prim_lag) {
> @@ -2746,7 +2748,6 @@ void ice_lag_rebuild(struct ice_pf *pf)
>=20
>  	ice_clear_rdma_cap(pf);
>  lag_rebuild_out:
> -	ice_lag_destroy_netdev_list(lag, &ndlist);
>  	mutex_unlock(&pf->lag_mutex);
>  }
>=20
> --
> 2.9.4

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
