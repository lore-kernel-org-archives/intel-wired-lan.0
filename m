Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB66606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 10:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=HScxWg8x;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=W5eUWfI6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D205960ABA;
	Tue, 15 Dec 2026 10:36:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FBBzRTwE3Pr2; Tue, 15 Dec 2026 10:36:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A585160A96
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797331017;
	b=DzRPqAuSBOVqSNusEBCT/B5fXrW7DNycquUGrTnpYlboK5M2kuXUOn3BRAH4OO6KNhsb
	 KPXq8HqK1jM8T4yGQykNH1ZO+11PbcFeRaaucteZAN99NQEMzOUNmf+GwGpuXCvhfywbn
	 XwxgXzXPDZrPRItTEDJv3zRhuQWQhFMBcvU0/avY+PfDOMYRXtwGZyEG0l2oCbB7osB2g
	 9hxHXYCzFnyOs9XDNHQtg2zBxkjtMiqiHiB+t0Gdp6MtGMxp+bjx6u/8B00uhCHrzQh2o
	 KGKOEsVqkcxwaGnp2xQPGMOG7eFQTQIm8pEaG/LZw2czEr8jDZWN62oJArzVEPr/KHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797331017;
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
	bh=fQfsy+I/f26kPSF6OwnXhCdyNRQEdrrABAjmdX0x9rM=;
	b=PbhWr6sHaZZQKKBkYkOL0firKl3/XCOEeUxq7jSeIDnCS7dJvCDFdetXqLg8pkmAXddw
	 ca7YBbjQTCWKSXtCKVoAgewgNrkSMKZQja0WbMLvydExh7IkkZwazuisbJ+7TXBbDOSrK
	 VjydGsLx19DVzjEjcA5tWGrUyBNPKEHkO6LCflFyXL1880qAmauUAqiuYUrctCwooD0sj
	 isezbZ3bi08NfarOm2i/+RW3Ici5zu7ef+hLz7Wyry14S+EZaQBSqQl6u4QIs5GHe5OhI
	 M7enKBj+/vjCT0UHm1Gv4CQpiZu13M2aMcbeuK9/qRff78sIkp/huoc1KubGrDWniRQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797331017;
	bh=fQfsy+I/f26kPSF6OwnXhCdyNRQEdrrABAjmdX0x9rM=;
	h=From:To:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HScxWg8xeikyuFYD22PGXwgcgXR8BwIhA4emrIeN8x1LOa2tSiFVcKc8d1NkMXNmO
	 WfsKsTDTrkPf++OdZVhB5GOvV+gz0Nm0UihLxUE6OqDGDnYEpApz4wWwYaJBcIBfz4
	 lZlerRG6gw7S8vpBwiAPSrpnTYz4wtrbX5ZZdSyrdEZJZ+33J8E65ua0/Ljp+bjaKY
	 t5Yf/sXtb1KhTwpJTAsqILQNItmdRvY8Q85Pn7dQyEc9isEkyKmxJo73RkqUtEMNSS
	 m06hhrEbGXeVievzBfHiO4ft7KMQrM67BmR90K5B2HsCaosf+3mUwjjhd3kjYc1f47
	 m8HrHdKt6RlbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A585160A96;
	Tue, 15 Dec 2026 10:36:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A45EAD3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 10:36:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 95C6D402DE
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 10:36:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qivb8zm89SLO for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 10:36:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8767A40108
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.14;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=W5eUWfI6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8767A40108
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 10:36:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797331015; x=1828867015;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=fQfsy+I/f26kPSF6OwnXhCdyNRQEdrrABAjmdX0x9rM=;
 b=W5eUWfI6nLFdbIt6gyz8UindJ/4KBlIvKtjFnTHpgE3nr05UV/9v1Ch+
 N48shwcF5WllMg6LRb5s4qhaL/s0R9T3LeOa91te8Yqc88n3G6fupjsbh
 9cncKErBPkhX+jgWT78EN808iMWADups8CcenMHFSMfitWehd0PVWaJxf
 FQTNSi0qo9yIKo8Cmn2nivZq4iPYPJQ0IMIhAxwGxnZbaNo5eoiPGqdaW
 3Zb8h687jJclJKLItwuGf7DiWvZA0B5JAPvqvZHaBQorHL1cyGgqAd7rL
 TRNjRBO87xYx/hrxPV0ELZZf0HcOOjqu/P1yH8sh5UUQ8Eo6dMm8bP9fK Q==;
X-CSE-ConnectionGUID: UCdzg62lRp2sIPObcKd+ng==
X-CSE-MsgGUID: P2IIgV6SQS2SVV6p6CB4qA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6349436"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6349436"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:36:54 -0800
X-CSE-ConnectionGUID: u/V6u8cYTHeUUaf+q2zGhQ==
X-CSE-MsgGUID: +t/B/tOzSdSz3gkd10rgnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17027117"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:36:54 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:36:52 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 02:36:52 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.43) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:36:52 -0800
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 (2603:10b6:610:34d::22) by IA0PR11MB8400.namprd11.prod.outlook.com
 (2603:10b6:208:482::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 10:36:45 +0000
Received: from CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584]) by CH3PR11MB566895.namprd11.prod.outlook.com
 ([fe80::87f5:c8cf:d52:e584%2]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 10:36:45 +0000
From: "Loktionov, Aleksandr" <aleksandr.loktionov@intel.com>
To: "Hay, Joshua A" <joshua.a.hay@intel.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>
Subject: RE: [PATCH iwl-net v3 1/2] idpf: bump req minimum vectors and fail
 gracefully if not available
Thread-Topic: [PATCH iwl-net v3 1/2] idpf: bump req minimum vectors and fail
 gracefully if not available
Thread-Index: AQHdidlkEMXx9V5p3UmXcAIAW7qsobdd7HTg
Date: Tue, 15 Dec 2026 10:36:45 +0000
Message-ID: <CH3PR11MB566895FAEB39E24B562D9B7782E55F2@CH3PR11MB566895.namprd11.prod.outlook.com>
References: <20261212013527.758496-1-joshua.a.hay@intel.com>
 <20261212013527.758496-2-joshua.a.hay@intel.com>
In-Reply-To: <20261212013527.758496-2-joshua.a.hay@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB566895:EE_|IA0PR11MB8400:EE_
x-ms-office365-filtering-correlation-id: 55f87d9f-c904-4aca-da4b-08df5a9750f0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|38070700021|261021123027099003|10067099003|261026140227099003|261026121527099003|261026130827099003|261026135527099003|261028144727099003|261102123227099003|261021133027099003|261022115727099003|261022075727099003|261022105027099003|261021130227099003|261021135927099003|261022113327099003|261021121427099003|261009223027099003|6133799003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: e4feI9sTmdXjLF99ErHWZgXu0xEQiSFT/FoFjRT/SXWD+zY5kWPk5nBUEKkIYjEHKyEOJNxskAupo3QO5APP6E11WrogD3Pf0PgYPGvOPw/lpfZEImlhUUmYbFem9OjFmdltbwtiAoELdUpUrIwFYHW/Ja/orKC4PHroXphczzkAsucc/Ppe6K0sWKU8nZNMs5GMbRbXaZIOLTpt4oC++mVvsPX9udQ/ZgzMC+H23v3YAcK4cKsDT8ZnGqoEc4uACkw4EhExMQ74P9RRaD9CdYhVBT5FC7z9zc9Zzk4r8/trSPhEGRM+f4u1/Rv9lmZLZ8P4cDi6b6EnnOwP4zF9LyK4dJqoKGkA73gxXzaYfzjxrLTE7G70ZgCXnfVlItnIWOcaeLjTC4lz3rZLUStK6oZUF8TI1JoCbdK8VCElopv6JyM0RoC06dw1VwY+fXXcW9zbGgvYhVHkFWCLcmdcsi5L1qPb7yn0GxJ+kC2M6llJdVvwqJwsSes6DUP8b8bzxJFVjUE2x9yelwGmxOCPVzJI8JYEly6dqx8PC6xAGKbF/P0Pl33vFTFRVGxoGRffiSZqfxD/08L6YDrv4LVfimMd0mqfezdx6Y0Btfat96Qtl/nORDq3lheAnBqnH/xLfny+wN6sN31qvgcXMLmvJKaGpkK9/WNgtsPgWMvgDpC6bmfXo+SjBqLhZxf+9hSL8V5juXDDlyYEDhay4sBf3tJe9gJqy80eDPrU448i3yg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB566895.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(261021123027099003)(10067099003)(261026140227099003)(261026121527099003)(261026130827099003)(261026135527099003)(261028144727099003)(261102123227099003)(261021133027099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021130227099003)(261021135927099003)(261022113327099003)(261021121427099003)(261009223027099003)(6133799003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?cEH+o6KBIlnI4SfoNQJMP3SKzRvW618hvIw56HcNQccVpKv+g+h4aKKhP+Xu?=
 =?us-ascii?Q?aMnz4gt8255+oxYYL/5CdoaFUz82vyLdVBCICEdhenpBd7P0jt8B0V+/u6nc?=
 =?us-ascii?Q?3jKQwmrXoBj9TbJZMEhqh4P23l9hfY5Won2Lnn64kj+G/dz5MtT5aogJxfsR?=
 =?us-ascii?Q?L8E6Vge5LweS7biQb4SZ40ZzehkUrqeqzSGs5qxAdbaQcWKQr0XlMl+e+ThY?=
 =?us-ascii?Q?LLNOSxetHpr9CyQ0XZu2MIjLw0jHdQQdRyrvf4rFi1OwhWluhnlTajn7UIIA?=
 =?us-ascii?Q?hGikuCxwFNjNE21mNZ644bxeS7uHOFA3rrNPDJICKKOEb4T+G3WtQhpDjIos?=
 =?us-ascii?Q?XKKPWSmU/we/drVkrdyZyPqrIAIq4nYXTSyQ8jejSB+yjkYTV47IAnsuxyZI?=
 =?us-ascii?Q?ftgrrPipsy6Lk8H44hXpmfd3RwrZXFp+mVyBDMoAfz+qsj2hodtYsbzgzm9b?=
 =?us-ascii?Q?+vEnBL/bt3iSmksNzDKf+biDzqGOC02DYGB17wU1GUgY/X7weutfpKVRbmZN?=
 =?us-ascii?Q?wn2FaYwC7lk6HgsFUbDgHAKGLyx/GBcm6f+ISftucYCh+43feHxh6OXvYu8a?=
 =?us-ascii?Q?rZ3nFfv+naBbmvcm/Km17FaN0LhIpCI/LTI44XXYdK3WAJD4Wqso5FMld+9w?=
 =?us-ascii?Q?VIglIybDaMtc07mDDbeZsnbzEC13QoaZUxkucPfij1JqhnMP54zcAyVQ+jIV?=
 =?us-ascii?Q?c8NuAyx/ZodBFQbah9elnA+tkE/RIB8daogJN6MwFk/5XVM3S9bssoCh+4jy?=
 =?us-ascii?Q?XzDW0EaYG3kAE5enAe7fK4dA4menrq8konnKc7Ipz6Foaqdiad1a3ESIvO30?=
 =?us-ascii?Q?Gj2cwnRS+EbsCI9xvikFRTyqBPn5YlhmhtHRbXyVJG9iprWeLZejpCA+EP65?=
 =?us-ascii?Q?FOIkrJglHNgFFgWUbQI6BO4D6M6xVy4NLYeixwBa2YoU6XVXP5itQkqLU2zO?=
 =?us-ascii?Q?CIELn6b81TgwZQzlRZ7gemUKTs02EWKtekSm9hMlOMdnMXQe8/La2uUo2TOI?=
 =?us-ascii?Q?nLql/tNQrj51DvK8bFpjWiNULcchXRoPkw3ulP9XM6FeXvlpkraKIN/ae9kp?=
 =?us-ascii?Q?dD7+v0OYGoZSp7id0rZ7MECqGLS/+qdWPokzdMSVYCua9mxj4R9ibym1Tafn?=
 =?us-ascii?Q?3ZjeHNvNau5+eo2Lr8R18f+dkPi4KGuxucddbKrwiwk7F9HO4KJdF33T0aqf?=
 =?us-ascii?Q?teu7IUwfPL+jdJsbKy7crh7csp/mfmbMXKR5GFrEUVcpnWWptbYP1BjELfIi?=
 =?us-ascii?Q?zaWAyX3afhPIgywmu8XvfBBx+f/4xU/qxw3Vw2y+gXNYgPZUUujzwiaBsDzX?=
 =?us-ascii?Q?XG8eGmKPVMRd7C/RPsr3hPZ+YuPdRjBNeOkmv9edhTWw4YDoECufRQV2URqd?=
 =?us-ascii?Q?LEWT7JCEPAv5v30YhmoKoIyFsO3fn9UlS7Ybx2ncBYDFcqYIyXWPwqA9Xs+o?=
 =?us-ascii?Q?X+Id6tQJXhoVOi8hCVNd9aPCFwXfhVTP6eb9Neb3pnTDDBORluAnNY6gqfWh?=
 =?us-ascii?Q?sT8+pETtwOcei+8xX3HCp8+cjFbcmz9o5s67NAhDg8W5umRThcfVfyy5J8N7?=
 =?us-ascii?Q?91gtvU8Ig/0J/UfOPDSUx/zBCpPvcod10yQ2Y0YgHNYuKQQB6VFA0Uf13W8I?=
 =?us-ascii?Q?gerndALnvLPnYw6nfj+d8YF/YqjQ6IXtmgo644Y/3BBjh65oeInwEYbrE3XG?=
 =?us-ascii?Q?XA+hK4PPRRcLVU4rqQT1uP0VIRTCxvwHH8Pyg/LcL8LO93k6KY5T5J8X59WQ?=
 =?us-ascii?Q?3afeSc7gRA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: hICe7UgNibFPuq/+MtumKKLc+B6XNKUv56qxeCHvswh3zT8IL/deiaxSQM93DQTDjlMRf5lvJk+0rtUUDzGnIbKw01li2DtcbBky0kjogqi15cW7mQs9gRkR835zKlUqzDwaXgNNiM/7T+oh13QOw5aAt7FSxhOPANkfIrbbiK8EIBlDazfKOKub+In+TcG6GO32Y9m3I+Cgu2k+UcqZ8MV1kcy8Kge3m3Dm9LUE9nWpH+YQgW6oYzvF4A/Yh+1uMtSHolSljpqMWImgPk1PIVvUxGGTJRcqIvhJbPeW2DR1tOD1tyN8lAts0rf3WF8DJv8RCd1aShQLBSJpX6+GGw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB566895.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55f87d9f-c904-4aca-da4b-08df5a9750f0
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 10:36:45.4082 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nncbC22TkqvDFEEcp3C7C0FpXY9tn3nz3YDmH3GfgGpVxDR3QHAuLGhn1pqK6YM+uKfGPXCP023Yv9dkJ5JNZHydfX8LYENF5ErPSOOjD2M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB8400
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Joshua Hay <joshua.a.hay@intel.com>
> Sent: Saturday, December 12, 2026 2:35 AM
> To: intel-wired-lan@lists.osuosl.org
> Subject: [PATCH iwl-net v3 1/2] idpf: bump req minimum vectors and fail
> gracefully if not available
>=20
> With the addition of the of the NOIRQ reserved vector, each vport
of the of the -> of the=20

Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>

> actually needs a minimum of 2 queue vectors. Otherwise, the
> IDPF_RESERVED_VECS can steal the one reserved vector, resulting in
> num_q_vectors =3D 0 and an eventual divide-by-zero during interrupt
> allocation. This is triggered when the vector pool is exhausted before
> the next interface is brought up, e.g. if the first vport requests N
> number of queues/vectors where N >=3D num_allocated_vectors provided by
> the control plane.
>=20
> Fail the vector distribution if we cannot get a minimum of 2 vectors.
> Propagate that error to the callers so we fail gracefully, i.e. fail
> vport_init|alloc, and do not attempt to reopen after a Q_CHANGE soft
> reset failure.
>=20
> When RDMA is enabled, fall back to its minimum vector allocation if the
> original reservation would leave too few LAN vectors. This prevents the
> available vector count from underflowing and the vector stack from
> starting past its end.
>=20
> Fixes: a0c60b07904c2 ("idpf: add support for nointerrupt queues")
> Signed-off-by: Joshua Hay <joshua.a.hay@intel.com>
> Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>
> Reviewed-by: Madhu Chittim <madhu.chittim@intel.com>
> ---
>  drivers/net/ethernet/intel/idpf/idpf_lib.c      | 16 +++++++++++-----
>  drivers/net/ethernet/intel/idpf/idpf_txrx.h     |  2 +-
>  drivers/net/ethernet/intel/idpf/idpf_virtchnl.c | 16 ++++++++++++++--
>  3 files changed, 26 insertions(+), 8 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> index f0ebc0f18620..a972c7f72f3a 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> @@ -276,7 +276,7 @@ int idpf_req_rel_vector_indexes(struct idpf_adapter
> *adapter,
>  		 * default pool of the stack, use them for default vports
>  		 */
>  		j =3D vec_info->index * IDPF_MIN_Q_VEC + IDPF_MBX_Q_VEC;
> -		for (i =3D 0; i < IDPF_MIN_Q_VEC; i++) {
> +		for (i =3D 0; i < IDPF_MIN_Q_VEC && num_req_vecs > 0; i++) {
>  			q_vector_idxs[num_alloc_vecs++] =3D stack-
> >vec_idx[j++];
>  			num_req_vecs--;
>  		}
> @@ -354,9 +354,10 @@ int idpf_intr_req(struct idpf_adapter *adapter)
>  	}
>=20
>  	if (idpf_is_rdma_cap_ena(adapter)) {
> -		if (actual_vecs < total_vecs) {
> +		if (actual_vecs < total_vecs ||
> +		    actual_vecs - num_rdma_vecs < min_lan_vecs) {
>  			dev_warn(&adapter->pdev->dev,
> -				 "Warning: %d vectors requested, only %d
> available. Defaulting to minimum (%d) for RDMA and remaining for
> LAN.\n",
> +				 "%d vectors requested, %d available;
> defaulting to minimum (%d)
> +for RDMA and remaining for LAN.\n",
>  				 total_vecs, actual_vecs,
> IDPF_MIN_RDMA_VEC);
>  			num_rdma_vecs =3D IDPF_MIN_RDMA_VEC;
>  		}
> @@ -2120,8 +2121,13 @@ int idpf_initiate_soft_reset(struct idpf_vport
> *vport,
>  	 */
>  	memcpy(vport, new_vport, offsetof(struct idpf_vport, link_up));
>=20
> -	if (reset_cause =3D=3D IDPF_SR_Q_CHANGE)
> -		idpf_vport_alloc_vec_indexes(vport, &vport->dflt_qv_rsrc);
> +	if (reset_cause =3D=3D IDPF_SR_Q_CHANGE) {
> +		err =3D idpf_vport_alloc_vec_indexes(vport,
> +						   &vport->dflt_qv_rsrc);
> +		if (err)
> +			/* Do not attempt to reopen */
> +			goto free_vport;
> +	}
>=20
>  	err =3D idpf_set_real_num_queues(vport);
>  	if (err)
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.h
> b/drivers/net/ethernet/intel/idpf/idpf_txrx.h
> index fe0c913f9bb9..ac243a62d8d8 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_txrx.h
> +++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.h
> @@ -58,7 +58,7 @@
>=20
>  /* Default vector sharing */
>  #define IDPF_MBX_Q_VEC		1
> -#define IDPF_MIN_Q_VEC		1
> +#define IDPF_MIN_Q_VEC		2
>  #define IDPF_MIN_RDMA_VEC	2
>  /* Data vector for NOIRQ queues */
>  #define IDPF_RESERVED_VECS			1
> diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
> b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
> index 7b230d41e3d3..d78dd78c4797 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
> @@ -3359,9 +3359,14 @@ int idpf_vport_alloc_vec_indexes(struct
> idpf_vport *vport,
>  	num_alloc_vecs =3D idpf_req_rel_vector_indexes(vport->adapter,
>  						     rsrc->q_vector_idxs,
>  						     &vec_info);
> -	if (num_alloc_vecs <=3D 0) {
> +	if (num_alloc_vecs <=3D IDPF_RESERVED_VECS) {
>  		dev_err(&vport->adapter->pdev->dev, "Vector distribution
> failed: %d\n",
>  			num_alloc_vecs);
> +		vec_info.num_req_vecs =3D 0;
> +		vec_info.num_curr_vecs =3D num_alloc_vecs;
> +		idpf_req_rel_vector_indexes(vport->adapter, rsrc-
> >q_vector_idxs,
> +					    &vec_info);
> +		rsrc->num_q_vectors =3D 0;
>  		return -EINVAL;
>  	}
>=20
> @@ -3424,7 +3429,9 @@ int idpf_vport_init(struct idpf_vport *vport,
> struct idpf_vport_max_q *max_q)
>  	idpf_vport_init_num_qs(vport, vport_msg, rsrc);
>  	idpf_vport_calc_num_q_desc(vport, rsrc);
>  	idpf_vport_calc_num_q_groups(rsrc);
> -	idpf_vport_alloc_vec_indexes(vport, rsrc);
> +	err =3D idpf_vport_alloc_vec_indexes(vport, rsrc);
> +	if (err)
> +		goto free_qreg_chunks;
>=20
>  	vport->crc_enable =3D adapter->crc_enable;
>=20
> @@ -3442,6 +3449,11 @@ int idpf_vport_init(struct idpf_vport *vport,
> struct idpf_vport_max_q *max_q)
>  	INIT_WORK(&vport->tstamp_task, idpf_tstamp_task);
>=20
>  	return 0;
> +
> +free_qreg_chunks:
> +	idpf_vport_deinit_queue_reg_chunks(vport_config);
> +
> +	return err;
>  }
>=20
>  /**
> --
> 2.49.0

