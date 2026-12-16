Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A41606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 11:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ofwGtdqi;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z/KRvl1l
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3FAC860AFB;
	Wed, 16 Dec 2026 11:14:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mbrk_JOjznms; Wed, 16 Dec 2026 11:14:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 69AC760AC1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797419665;
	b=hTAXCgJK0OyqPZHcbBFy+HzuSBfHPnFImONKGF5MqWiTN+e1qEsajrAt2XFmo6JNbviE
	 xIKYhudcX9DIPkMh31sYGLs25YwAD0lp4vwzlOxqI3qfLSOxiRb0U/i46LkRTtN/ZqbJ+
	 d5u+VAkcf2fUMr8lV3KG0LAYhZpqhSDCQP3kI3Oxq8qgauRAl2eIAeoQpHtFrpfT3Smne
	 UH5/Xwtkr2bddCWumI3jv4e8ezhCj4WlTjue3VgS6kQ6/PQ3XNOQwY1hC1+PQW0cqCDv2
	 mU7UDR5WiYmi4F3liNhw+LONaLr6ihRlef1dfY9dgihFiRTP8nZ/jW+43nlBfQW4EdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797419665;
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
	bh=z5C/RCiPuCz7DGPE5zjdxUWFcCvxGZvK5xZwwVMolYU=;
	b=ieZY+LaMhT22nYz988MjsGoGkAvaQ0BxrCvc5sm181lzMQc8FR94wZeDFssKnn/ROpdV
	 zC3Bt0Pr09xe1XkkpMJhvMEVg5Uukylc3fi6pIgPvZtzPosaiAY2vztEEb+Xwg+cMi1Ho
	 o2Eo7JmCxpZ609qCmMyurtoDEPxlL4ZpSz0teI+YllxKl9k78zHP67troSJEnwM3QbgqD
	 p/eZzDIAx68gfONAlv1Xjy2+Xc6qDcFDVNC/XsEPiV/EnpT8ylMkhBIJaXl3kM/r/HQCO
	 TToNoUrsIj/mlgpEzVKgATaAGGanhUqSM7OJSWYGgeTpD/og1+uBGYJm/OA2ZvQmSYA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797419665;
	bh=z5C/RCiPuCz7DGPE5zjdxUWFcCvxGZvK5xZwwVMolYU=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ofwGtdqi8KN15jteVIJSkwvhg8Mx9uQaUKm746XUOB6G7e9/pOTgcU23AcOfF4FC+
	 Di7HQh8dHQmBDWfBg/HVl7uBICe3wHU8A5H50rjxECr08QmWnBGw/xfe1pIkav6P/p
	 Q1iexcyYghxGm43YCAKxrhlp9TNLotBNF4jPmtLh6bxR8QrZdTXb9FnQVIxTJUeLWt
	 carE2eemcgcFJtJPVMiFwTOywJZEYinNYHhSei5jaDXeuQNV7rA0+DqKsgPNehxyGA
	 wg9dywvfTAkzQjUVuWYBSGdYWGenC3BsplgEmPHRYSQxPjWUO9VoOw00kQ93D/oj21
	 DZxGfkNiNDXiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69AC760AC1;
	Wed, 16 Dec 2026 11:14:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D9DDF3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 11:14:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 13FBF40E59
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 11:14:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ALzAwGbnEw8c for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 11:14:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2FAB640B77
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jedrzej.jagielski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=Z/KRvl1l
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2FAB640B77
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 11:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797419663; x=1828955663;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=z5C/RCiPuCz7DGPE5zjdxUWFcCvxGZvK5xZwwVMolYU=;
 b=Z/KRvl1liAHh35V5saXlgv6UMOLX8A6HVfzyw1sVSJ1wQX0eYKHeDQjl
 QB6Dg0f/pnrmPU2oEzjLJh6BkQ0cudkGe+bPw4k/U7UInMtNpbDkrtlyq
 Z+Zohso1d2gXuSVle1oRyGClnbrdssJwJ3+tVkAZrdnwcFVQMQqH6PnKw
 eMGInxZUHPnrV/LpJWws5bqTp6bTtRxZsTi4Fo0Isz1alqtXvyldar9K8
 S7X7UbIHWJ32b39EhREFjU8ZEKbqVOwb4vGIlqPwHsKLzf6Unkg6HAS2X
 VSouo2SvpIErhpoRN4RDLlFsYoKz/NIwN8GQNeQCXPlMWKqj7ylMqHkn+ w==;
X-CSE-ConnectionGUID: S68XTAFIRxqO7cA10/LWDA==
X-CSE-MsgGUID: xFj6x/iFRXSMwrmrduSyjw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6503489"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6503489"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:14:21 -0800
X-CSE-ConnectionGUID: iLOFMzoBQkSh+Un9Y6da8w==
X-CSE-MsgGUID: iEP1CFhPTu+7W2wRHISV3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17812977"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 03:14:20 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:14:19 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 03:14:19 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.40)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:14:13 -0800
Received: from PH0PR11MB5902.namprd11.prod.outlook.com (2603:10b6:510:14d::19)
 by PH7PR11MB5793.namprd11.prod.outlook.com (2603:10b6:510:13a::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.17; Wed, 16 Dec
 2026 11:14:09 +0000
Received: from PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37]) by PH0PR11MB5902.namprd11.prod.outlook.com
 ([fe80::f95a:602a:34d3:5d37%5]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 11:14:09 +0000
From: "Jagielski, Jedrzej" <jedrzej.jagielski@intel.com>
To: Antonio Quartulli <antonio@mandelbit.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
CC: "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Janis Edvarts
 Lacis" <janislacis06@gmail.com>, Alexei Starovoitov <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev
 <sdf@fomichev.me>, Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>, "Kurt
 Kanzenbach" <kurt@linutronix.de>, "Fijalkowski, Maciej"
 <maciej.fijalkowski@intel.com>, Heiner Kallweit <hkallweit1@gmail.com>, "Joe
 Damato" <joe@dama.to>, "Rafael J. Wysocki" <rafael@kernel.org>, Sven Auhagen
 <sven.auhagen@voleatech.de>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>, "linux-pm@vger.kernel.org"
 <linux-pm@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "bpf@vger.kernel.org" <bpf@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH net v9 6/6] igb: only allow runtime PM if the device can
 wake up
Thread-Topic: [PATCH net v9 6/6] igb: only allow runtime PM if the device can
 wake up
Thread-Index: AQHdjUfwENSAd28nNEOOxogYc69hV7dfgPsg
Date: Wed, 16 Dec 2026 11:14:08 +0000
Message-ID: <PH0PR11MB5902B4E2F36C75837F8F4064F05E2@PH0PR11MB5902.namprd11.prod.outlook.com>
References: <20261216102346.2580138-1-antonio@mandelbit.com>
 <20261216102346.2580138-7-antonio@mandelbit.com>
In-Reply-To: <20261216102346.2580138-7-antonio@mandelbit.com>
Accept-Language: pl-PL, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0PR11MB5902:EE_|PH7PR11MB5793:EE_
x-ms-office365-filtering-correlation-id: 2c80d13c-089e-4399-b770-08df5b65b4c7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|7416014|23010399003|376014|1800799024|366016|4143699003|56012099006|11063799006|38070700021|22082099003|18002099003|261028144727099003|261022075727099003|261026140227099003|261026121527099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: ZIuQdbY2GdT6oZYQxm9R58QlyLg5MWLjjymezC4qyuqA+LoTa5tBhMoag3q+8c4AS+MSttY/pnhUnbZdSWl8niLExSVGcXHtiKWCw/A5WxVMrbhl0Vv5kla9QS6pGuRjOQpRXMcfTAtg0y2MZIBRW+Hg+pPwCtsXNN3Jy/4hS5Mi+0UIYJcGYRwyeFZpoeZ0M/dymTQiH7xt3o41nnADjaQ3T+crrTS03c92UpMrz1CzMGc41Qp3O7cLqX42MBbrpU5DUIW29xkGJLCs0YVPcYOz2WvKa2Hmoq7ONM7QfrLagwz2SSB364Sq+PcvvYsUvQOZTm6gr/E6ofzuOdZHL/qxmVlZTkM/OyP8PjO0zvLqVnQu2cr4hNdsOgT4ehTRdnQwsuehBw6VMfeCuyZkzlhQgKEJE8a70I3AnrzyKL2W+OQaULbaPwelvrH22yDPRIBhT7bPYrNHXgFEdTnBc81x7kNcy0PiGyEwwaFUOQfdT4ehcc1J39oJebs7e5YzVs5g/AhbEZ9DXtc3Rapx0Ht2Y6nzxls3rFUDM1ZleBrV5qWcd2MPENWI3mKRimpYQwU82H3GYKlVGrKKIxDlEkxX7DxENL5DU1f6M/nwqTFKwbdWyGii70GhLahtjt9qSd0rylyTcbn0HStYRLti+tacDymmwc0tUukBNMwhLCI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5902.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(23010399003)(376014)(1800799024)(366016)(4143699003)(56012099006)(11063799006)(38070700021)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Z5o/5pdU1R8mBpH7hDLGW5Bk9bQdO5u/i/jRG77dhh1EiJ3RTocvguDvUNn6?=
 =?us-ascii?Q?gKJ3UxynxyOhq1MY9RRnFrtYnANQ0CCPcelWrwGnFx5JVpuXn0DVKXFbNqeW?=
 =?us-ascii?Q?WlEQYeEdEqDNHKi2qx/IBop6Xxguw9B0S4WEi3U9yEStUpYmMjxkQriecNFu?=
 =?us-ascii?Q?wClaWs+i0V3j7O7XcivE9CwpmS9c2Y5O7cyXWIsYouAdJKD4dG/ywuUb+E7J?=
 =?us-ascii?Q?TOgkFXPnD0Z6Fjh1eVxbB7Xy156o9kiRtChNAzqLSEZ70Q6zHqFZOCG4qpht?=
 =?us-ascii?Q?n5wiftbhF9PPwpKk8MqPzkZDwLLDVq03KK5zX0dPi28sMrGuR1rZ2ftk+wt5?=
 =?us-ascii?Q?bt3K19x18xxuTaMqr3dqf/BnfYPOX39yO9pRCo3bXanI4t16CfKhhN49VsnY?=
 =?us-ascii?Q?ktdNeeU8ytvk4cGIRDISEy4/pCLN8Ag3Y85P53PKZrDKhC6iscE/lEbx9KVw?=
 =?us-ascii?Q?GoaaTQCyzFQ+/LOFVvJRyWDUD5EN8bsP3w1uereyKaC+yTm2WPfkZxAHoUcz?=
 =?us-ascii?Q?yTaz9VopQSyYHotrfS0xkGiv5WKD2A4UjImLF7FqbV2J+qIar6RgYAO29wBz?=
 =?us-ascii?Q?i7LZ5Jnd2bt0CGAJi6M8ssBjvu+epMckAhnYwqjDzM84BaFh6hGfB+SqsJ3Z?=
 =?us-ascii?Q?IaibzvJ2agGz16bVn5j7HtltYsxXi8HhjRyvptqvE5ewroOjprif55NNKf3r?=
 =?us-ascii?Q?+qmRRFlNpiDCeYTi7I0NZihyUAOUJKCKfPsXxwsUXOR/uWiWYePlG96N9Q+x?=
 =?us-ascii?Q?Ei3wcfoTPX8IYj1450k0Dj1uerxxFu7t9W9f+sZHvG2W7o6wVXvhrbSOCbAe?=
 =?us-ascii?Q?uUy5lJCwAl/963+Q2xGXni96OohEcHLULhXfq2N8brh1AyZ5TNYf3jXsmWAs?=
 =?us-ascii?Q?vD958pq7cnlUoZy7whls8kaYDow4CrUE1BWi2SBkIJW//QcDe2aCUC4f4Oup?=
 =?us-ascii?Q?Ahi097Bm2bVZcQL4I9xOPv5+VeUHnPJFKVjrUpLkj52zFFaAySmhGBT8kHFe?=
 =?us-ascii?Q?YTve+mV2ere0q4+yuwwmzHgnHSeOwYHlUpdwUDOVqNFHHKKDDhTZ3l5/SvFk?=
 =?us-ascii?Q?7PxJDO3BzAm2aD1b6ujzzhCorr/6Lw5wkCdPBzR43aDZ3vM2nCrgqB2jC3Yt?=
 =?us-ascii?Q?Bhhhd1tv8US8NtytKz6bx0HPRuY/erwyrWfEc3alH/xVd0DjoeKTSOgD3QFZ?=
 =?us-ascii?Q?3sxUXoS41jnLPVkZ1t3eFmEa4ddoa2FwhK+akfXveLQyuOketC76G2Y0MaIT?=
 =?us-ascii?Q?dVw4+OgZjxcbzbzNit/8wGjV998x9AkffsrPeLWafQNA9DKbcq+3tHLXTUAR?=
 =?us-ascii?Q?8tHBDq/DmhWtTmxMU6pBf7cgd0sO+yvcnfL6iL3ofvMvIWS29I4g8v9bNPks?=
 =?us-ascii?Q?DdgJAYo/ef6Pxz7eIFu7/FWbRtrY01EmC3NH0Vi5HvD2CMQQrM9VyAe+tvUI?=
 =?us-ascii?Q?VwumLnLv/Fa/BI4s7HAK7UXrKVJV/TXpkiOwjBxn5o4+xhUhJZHVIR0si7AO?=
 =?us-ascii?Q?0jmRkJTafT0Cq/m4lfNU5qeVB1mDZLGPVxqv0BXcB29W+omECyHV4lcCzkcM?=
 =?us-ascii?Q?gpLs5bxYtHcggyrSZtpUQ9cw47hoSmqFg2lHeYaZHgUn1W1gHO7P0GWMDMC7?=
 =?us-ascii?Q?GjQCEy5HH2tv3o6qjevR00eI+5/9nLPkjkJEtctNlD7asDw7CQLob7hK1ocy?=
 =?us-ascii?Q?VLj//ZK2AQ49+FxJ7z64KRnY/o+fGmqI0s/7ytQWJrV4lI3QTU78X/xSuX9t?=
 =?us-ascii?Q?yD9wxnqVkg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Yh3hbHjbXwF+3IYUGFlGxde05B5ldZtdLpyBmkz6Bzv1E8ocmgKXAnbkTLVuI14DF98eKHhQ5OKkEXccnaGIr85/JNA8IGZTwJN3XDnuIU6GHjpv6rtvdkx2Q+JttTKaE8E/mFLGg0YdhkFxtECNxSZoP9xT4I94ULy+FyUkyFR5iQUfo9z6zA48QW15LkSWEXBPK42BHlmdX14soDGz2d6nhsY81+IXW/4a8tuvBrd7YU2dz0/DJNiTv79SI1zan3UXLm4J8XQ4VaOMHJ78P1KChQDTEBXSRd3lTVAFFY8U+GyCv45PNbcippYQlN9dEXmgvkVxtGaJvQHcC7iNTw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5902.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c80d13c-089e-4399-b770-08df5b65b4c7
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 11:14:08.9103 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 38KGcZ/4aqWHOVyThBSQWm+ofjrqqruEPyzA9bduIWXvtzDhL0O9argvgXGjDnhPHzQWVV/Yw3ZSj6L+LWdV5GrOoJ5kon5vzIs/mwLLjCg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB5793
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Antonio Quartulli <antonio@mandelbit.com>=20
Sent: Wednesday, December 16, 2026 11:24 AM

>igb lets the device be runtime suspended even if it can't signal a
>wake-up from D3. Such a device doesn't notice the link coming back, so
>the port stays down until it is resumed from user space.
>
>Only schedule a runtime suspend if pci_dev_run_wake() is true. Devices
>that can't wake up no longer runtime suspend, even with power/control
>set to auto. Checking it when scheduling the suspend, rather than at
>probe and remove as e1000e and r8169 do, keeps the runtime PM usage
>count balanced if the result changes while the driver is bound. Check
>it again when suspending, as it can change after the suspend was
>scheduled, e.g. through d3cold_allowed.
>
>Tested with the 82576 emulated by QEMU.
>
>Fixes: 749ab2cd1270 ("igb: add basic runtime PM support")
>Cc: stable@vger.kernel.org
>Closes: https://bugzilla.ipfire.org/show_bug.cgi?id=3D13562
>Signed-off-by: Antonio Quartulli <antonio@mandelbit.com>
>---
>v9: check pci_dev_run_wake() again when suspending, as it can change
>meanwhile (Sashiko); comments; dropped Janis's Reviewed-by, as the patch
>changed
>v8: no changes
>v7: mention the wake-up condition in two comments (Sashiko)
>v6: no changes
>v5: check pci_dev_run_wake() when scheduling the suspend rather than
>at probe and remove, which keeps the usage count balanced (Sashiko)
>v4: no changes
>v3: no changes
>v2: no code changes; mention the tested hardware
>
>Note: igc has the same issue: igc_probe() also allows runtime PM
>regardless of pci_dev_run_wake().

Hi Antonio
thanks for the patch

Reviewed-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
