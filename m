Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6160F606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 11:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=o7+k5kt9;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QiOzCiVj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3A4DE81F6B;
	Thu, 10 Dec 2026 11:25:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2VBWKov7-9vy; Thu, 10 Dec 2026 11:25:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B623D81F6F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901908;
	b=DlbsoB9ZJ5Bo8CBbkYshAQOHQLCiNgeK69IlcIXm1yz1Q6bieXp7h7NNJfS/Ek5MUZcl
	 8qoUdxAcNO7wizVRQGiGJOZXE+EfYD+X2Cs8BeueyggYXotq+/dr4JQcaxhJOmItGswEM
	 C89hQT6qvDae+PlZZkkYut3gfepxObgjsSi9zOL/g3Ls9GOJuaXnWYWxJZUHNdyq83Wzp
	 uOxbM+JJFrtprUYj8Cn3ot3wFpyGXR8VsUn4XoioqzKmuOxnA8xsDcUux70Vox06xjCaD
	 +yX4l9U1zOPkRG2KJSdnE0WW3XUA732RaqOgbLozRegrXsMQ3HJ7ovIfSADOTFrUgPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901908;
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
	bh=WTOn05Ao8S131zTosZ+TT4Aac3h4NFk/PqTQue5KWc4=;
	b=PgWzVBg9/tPayTb2CRRfn0z5rwRrGUW2Rmfu5ea3vkm0R7uF7mwHAVWcrM+lQbwPOGpy
	 VZa01urf/IJ64/hFcXgXEC526/0hK3k4ljK30kP08aIyn/clbhIbwqG1LoR0EbdwXimbW
	 /B/w8HCDbDNZ7NlZ2QuW0RbYSYQrsyRqATD2f4kvOMotKiBSn/SeQ2m+YbJd5OxPcjhs6
	 /vUBKRKqPgfw6v4ggfItIu8aFlOIvQNGQs8mc0hJkmoe4lt4Npfs73eVbkva+wfsvlEUV
	 Z0ut02vy5iqeyfR6Ral5WwfYg49mLAYSslRe9PMkcv79KqSV3gkWLZVJLkPjDMQES/Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796901908;
	bh=WTOn05Ao8S131zTosZ+TT4Aac3h4NFk/PqTQue5KWc4=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=o7+k5kt9w+Z8ssQjbUAkA6GP1qu7QO+0K+ECDSxwpjkYmXWJKFD3nXr8xOQTGALt/
	 p2H1+W0ZsXKHS5eUr0KEnt22c1x8ttZfTj2IwlapotIVMykY/PH2tedrUImj8zoSoI
	 qS4dti1BaiPIvDiSSFXOSAYywP0bP6n5LMVcq2HIf6YtjOmcrJZu8tU52IGAqjZg8I
	 L889EttujH6l9M1k5GVS+xsVpA+U/9jqnGuM0rRkfgjA+3x7HBTxYFZ4eYbQr+lJbV
	 +XEQPpHmVxEtqhzr9l5EDDivAz8cHks0ORaa8oWL3B/T9hk2b0E+/Zv9T2EFuEby0o
	 CpAVpAGPNiPdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B623D81F6F;
	Thu, 10 Dec 2026 11:25:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B8487111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:25:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AA22F6085E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:25:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wdp2daKjUf3u for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 11:25:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E316660809
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.7
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.7;
 helo=mgamail.intel.com; envelope-from=ayush1x.singh@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=QiOzCiVj
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E316660809
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796901907; x=1828437907;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=WTOn05Ao8S131zTosZ+TT4Aac3h4NFk/PqTQue5KWc4=;
 b=QiOzCiVj7ouGj/nQW6/N3/o7tX9o9pzlfAHyvOiuGiRQvQcFJZWB3+Ur
 OFr6oDsV2GFF2S0k2/zQWfdX7KvmJlT6scqiA4+pAloGxstRbIZGb4Ijl
 Vv+Tm134s0xTuOTEcA6Vg9HiFBYDPaODzGGjUBIZc0hNxIwc4tnmjXA+s
 b+NJrpQglsm70EASrpcoG0iIGF3tx1AR64dVyWdT7rlJ5MxfUn9l4OMVK
 p7N6mqhQ4yXIvIOFPMKbGvOCpW1ut3T5XbmixZssNW1Ynur/506jN+Pd8
 He3SKzxUmKfjDEbEUsk2zht053VFL9e60TMk1BnUbM70FJO3GgzwidLhD Q==;
X-CSE-ConnectionGUID: 1eoLBCPeRSGpN02GSbqIKA==
X-CSE-MsgGUID: zj3540MFTXyqKKov+hcm+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5745926"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5745926"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:25:06 -0800
X-CSE-ConnectionGUID: zIp/vONDTzqajoUFv780+w==
X-CSE-MsgGUID: Ymn3xXaRTD+pElLOhSDspg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15720363"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:25:05 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:25:05 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 03:25:05 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.37)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:25:05 -0800
Received: from DM6PR11MB3978.namprd11.prod.outlook.com (2603:10b6:5:19a::14)
 by IA1PR11MB6345.namprd11.prod.outlook.com (2603:10b6:208:38b::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 11:25:02 +0000
Received: from DM6PR11MB3978.namprd11.prod.outlook.com
 ([fe80::f43b:8079:e31e:73ca]) by DM6PR11MB3978.namprd11.prod.outlook.com
 ([fe80::f43b:8079:e31e:73ca%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 11:25:02 +0000
From: "Singh, Ayush1X" <ayush1x.singh@intel.com>
To: "mheib@redhat.com" <mheib@redhat.com>, "intel-wired-lan@lists.osuosl.org"
 <intel-wired-lan@lists.osuosl.org>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "jiri@resnulli.us"
 <jiri@resnulli.us>, "davem@davemloft.net" <davem@davemloft.net>,
 "edumazet@google.com" <edumazet@google.com>, "kuba@kernel.org"
 <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>, "Nguyen, Anthony
 L" <anthony.l.nguyen@intel.com>, "Kitszel, Przemyslaw"
 <przemyslaw.kitszel@intel.com>, "andrew+netdev@lunn.ch"
 <andrew+netdev@lunn.ch>, "horms@kernel.org" <horms@kernel.org>
Subject: RE: [PATCH iwl-next v6 2/2] i40e: add devlink parameter for Flow
 Director ATR sample rate
Thread-Topic: [PATCH iwl-next v6 2/2] i40e: add devlink parameter for Flow
 Director ATR sample rate
Thread-Index: AQHdWYeB5GhJcymLGUaB6JeaUZheHrdWfhrg
Date: Thu, 10 Dec 2026 11:25:02 +0000
Message-ID: <DM6PR11MB397883BE53B72DD5AAA7BA71A5542@DM6PR11MB3978.namprd11.prod.outlook.com>
References: <20261011134952.54887-1-mheib@redhat.com>
 <20261011134952.54887-3-mheib@redhat.com>
In-Reply-To: <20261011134952.54887-3-mheib@redhat.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM6PR11MB3978:EE_|IA1PR11MB6345:EE_
x-ms-office365-filtering-correlation-id: cbc1ae3e-211b-4b72-5140-08df56b03bab
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|7416014|1800799024|22082099003|18002099003|38070700021|10067099003|261021121427099003|261102123227099003|261009223027099003|261026121527099003|261022075727099003|4143699003|11063799006|56012099006|6133799003;
x-microsoft-antispam-message-info: SGvPdOtoxkjcgL2l55NzHT483PUD4M0vTxxCyeX22Fb+pDnSEQZadA3/YFqancO4HY6/qRrJ6XTaderL1W5bK7FXJp2GbLUXrRS629gP+okKO8PxvJUONY55CXC72RnkOLBmtYgqPZszqwDXb4WDZbf1WqgaotjvHKgmvGHVf7CEkp2PcQnAN1+UX9nGGLlaSs9gy6FYBcCgoES3kbQkOMmSu9jLMiASoHFNHAoQ1lQBDBVSlvS+NJ+HBflXNwyrn5WjjNfJiE9CRaEL72BHGvfP4BvyJqifTgsdQfhiFB6tsE+1oZB6KSr7ZKnPU6hPsK1s+oV+C4RuV4xjWU/nrBXEnMCnncKzpFaLPja11VOZ4Dk+TW4/wTBrE9cEvhTZnCsB4y5JTQtDWuvIbhFbhnczJrkVCPJ4Z5dy44rPL2bD+rbNSk5LtTFI9GZXuZo3LBEVO+djExyWp2xrasGiWLpc7axAbrOm20XnIMebtVDmwC2eaq4Uc0izgtqKnx5T9P0VhGlvu5DZQiVKrLhIr/r5mwxrZC5X5YZnBIV/7QY/Wj7q87OcnjC+D/byMdEPSb16xGdUUXaeNrPfhnbuMhqtIq/G6wGLST1Pb9be8eXKtaE6aBIIpr+chXA7g/cUrCEpDToZ4HLbUobggczZushoEbcciBSLSF1L4U8PQGPDWqbuUWrLBmkDVKvUK9reP9+edc6Qh+0wG/Mn9oDNyDvNb/xAdvJPtprNB6626RA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM6PR11MB3978.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026121527099003)(261022075727099003)(4143699003)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?vV8KulfswuGTQqzhrj+f6L5XfemFUt6YPBfuMekX8nCbCioh2Ghaci7TebOy?=
 =?us-ascii?Q?DGg6Tpcwm7Sm7rZJfrjjSi9yOxgIU2wZVFPcafM8gPi9gXxYlc+fkiQ3u5bk?=
 =?us-ascii?Q?Xyc8qq90+r7Y1b99LMUk8FO+LmTEvNb8VDDsyhv2HdwuhX53a2qyscyUEGf+?=
 =?us-ascii?Q?l2kA2zD4ykIXNLuuOBB9wqajrakpXjslMiCKl6eY7IiuKo6xNUCaxXhbJBHX?=
 =?us-ascii?Q?ON0c4dRh0OpKUtvDfw6FREtgiAO7M71Invp1xpg5eWQ/ee2WovTSfhYfRWji?=
 =?us-ascii?Q?xPyTq9nKAvdsSsbsB/pxoURRS6ImVuK9vcoEPBy8mFFEUdrZryZOoJ6UKjef?=
 =?us-ascii?Q?FaZVwXWrGN1eBmG0hmbqDiTLodq7eG0o7r9lIDpy3707cbeHJe0xsKKFiTnE?=
 =?us-ascii?Q?j6IAxusDqRrc0+xN5M+sGpw4b8tt/qB3qKFWETNnOtjqtUqZqlMOvWyN4sOS?=
 =?us-ascii?Q?4iUCNblnDDj5075KGoQflxpIs+0zRGMSwMs7Bo2+uwWuM2ekHPAGr6DdNYun?=
 =?us-ascii?Q?qJC2QfXZbg9fAKFyg+QQwXCxa1SUdMl0PmP6NmSzXu4PkjRAYH06FWezFs0b?=
 =?us-ascii?Q?AWC3Z4fS8mzdHf77QkhRYcWTOJqbq2PJ1p18JQbnkzgJQDqnW9RACqkycvzl?=
 =?us-ascii?Q?0cB4YZ8LYmArcYSw28ZypPQBxhJYcqVwM5sEA8OewR7mhSftJkZgO8R2eTMJ?=
 =?us-ascii?Q?jKNH4gLU4FtYGZjnkcBugpqZkGyBCTKcEv4s7XVX0OxSIZ5++hkb0Lv+ygOP?=
 =?us-ascii?Q?7Y5fTgWsDgQDD23OTz7cH9VY7zxqG3E4QZD4K0LgMCWovhWrY9C4i96rQwzR?=
 =?us-ascii?Q?Wxp+DhEZ01HqOHKD6bSCrXGdAxXGWGG6XuvgTlh7NrSUGX1qLwxRai1FSuuU?=
 =?us-ascii?Q?iyGgQ2u493W8Ftsusj+XzGTb6m9VekqvWtOHUB7RJDYyysXtMyZKfKnHYWVg?=
 =?us-ascii?Q?3apR+JNYLLA9BYkuU+6UszD9l7pSNjMltES11GvcgagThZ0oGYWHx0XIVebo?=
 =?us-ascii?Q?Wt0YUUGZD2bpRdXgsHc2kLvzrOwmTpTrW824dZqMQTLYLAn/OhBHAwC3XUvq?=
 =?us-ascii?Q?o5qk86430/S6IE853MIpQoF8Ap2VNnHXy4p7qOvT1fsH7Kob2F6pUe2Fu1sD?=
 =?us-ascii?Q?NWXMJEoKb0scbvQMRxZUT7L7aLF5q91yjDGe+HXY1oYpnD+G3p/jn+AEG1P4?=
 =?us-ascii?Q?XMMEzSXnora7e5oGrYogYjrt316BTwY4cCFv5G7zntmZTjoJbRpgRmcBkhOP?=
 =?us-ascii?Q?dQztfjV+Oay6zCrlGnA1fYA3/QjkoUZkTiqGTCXSZGE6yAiwazsBqSz4FdSi?=
 =?us-ascii?Q?i4ttewoRmXUhDdHVNDg2FeZWkME35B+Y6qcjxB6KamuvTx9TsdZbFdQMkscY?=
 =?us-ascii?Q?7aRy7DpAM3h6/NjKNJjknu+arVOkbpR8YCHNCOjKTsJHgrQ8vPbRcMz+oNWm?=
 =?us-ascii?Q?bb4zMP4ZYwslhBY6oLTMlAuBxjS9YX0TP4Svo5N34lv4P/PGNjJKOwR9xZh/?=
 =?us-ascii?Q?zg4b7CaCLM4VewvXQSEUh6C6BreLl9KrL+wn6wyfvNHOQg15pZK2kEl/PG5F?=
 =?us-ascii?Q?3IaX+cBLH5pBioFX8uFuVPM+GTA2pJtn6EZPwtaEvTODaXVn3z8m+9GXtfXs?=
 =?us-ascii?Q?coWg8RrVpli0o/2TCMrYKustFOi0sWXco0HXVKADqariMHTMozE6T1r5Uut6?=
 =?us-ascii?Q?LGoHsak6W3H/pMSBNiJgWbfGHuRx3sK+hh4eS+eLTdyV4IICfV0C8SD4ixzO?=
 =?us-ascii?Q?u0BnoPi55w=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Ene05Cqk3+86Ag2qZjaavTaXx+qQ8gZtOaFKfRip66amS4MhgGh3WmEvVVV6AK59p8caGxIyFzIq9M5nF8col2F8D0nJ6GaFYWp6A97hizGUskgtX+VxUR+rdUG5DmqycpqHfEsvA355caY8QEtXRxFlN61FmNZT0pDYy16kH9k4K/52KQgad60tTxA2NPNBNX+Kg3aTvAlgPdBzCrHKl/woKsDTsuVNuzuL3sYy2PQ0WfHI8C3rAYjZMWvCh3dZCiGpCQIcDfYYfjiXgChn1nkN7XbB7lB0X5y7kDD6nT4wtrGEfvJav0bB6WnXaZs1BXGfXxxrYzYzBMGHgwFg4A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM6PR11MB3978.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cbc1ae3e-211b-4b72-5140-08df56b03bab
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 11:25:02.4847 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Gl5WAtGhzGqnExz1wqEdIa+Pj7V88lasrkAt9lA8dcIMAfuxWE7BFb/Xhiqyfzy1YuyhiUfHu1N9fVI5QJFPJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6345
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> -----Original Message-----
> From: mheib@redhat.com <mheib@redhat.com>=20
> Sent: 11 October 2026 19:20
> To: intel-wired-lan@lists.osuosl.org
> Cc: netdev@vger.kernel.org; jiri@resnulli.us; davem@davemloft.net; edumaz=
et@google.com; kuba@kernel.org; pabeni@redhat.com; Nguyen, Anthony L <antho=
ny.l.nguyen@intel.com>; Kitszel, Przemyslaw <przemyslaw.kitszel@intel.com>;=
 andrew+netdev@lunn.ch; horms@kernel.org; Mohammad Heib <mheib@redhat.com>
> Subject: [PATCH iwl-next v6 2/2] i40e: add devlink parameter for Flow Dir=
ector ATR sample rate
>
> From: Mohammad Heib <mheib@redhat.com>
>
> The i40e driver uses Flow Director ATR to periodically update flow steeri=
ng information for active TCP flows. The update frequency is currently cont=
rolled by I40E_DEFAULT_ATR_SAMPLE_RATE and is fixed at driver build time.
>
> On systems with a large number of queues and high-rate TCP workloads, the=
 default sampling interval can result in frequent Flow Director reprogrammi=
ng for long-lived flows.
>
> The amount of TCP packet reordering observed on some systems is sensitive=
 to the ATR sampling interval. Increasing the interval reduces Flow Directo=
r programming activity and can significantly reduce the associated reorderi=
ng.
>
> Since the optimal sampling interval depends on the workload and system co=
nfiguration, a single fixed value is not suitable for all deployments.
>
> Add a devlink parameter to allow administrators to tune the ATR sample ra=
te at runtime without rebuilding the driver or disabling ATR functionality =
entirely.
>
> Signed-off-by: Mohammad Heib <mheib@redhat.com>
> ---
> Documentation/networking/devlink/i40e.rst     | 21 +++++++++
> .../net/ethernet/intel/i40e/i40e_devlink.c    | 46 +++++++++++++++++++
> 2 files changed, 67 insertions(+)


Tested-by: Singh, Ayush1X < ayush1x.singh@intel.com > (A Contingent worker =
at Intel)
