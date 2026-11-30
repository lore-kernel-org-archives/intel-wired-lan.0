Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DA9606A327
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 16:58:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=m+wxAhdm;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KmXbLn3i
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A90484069F;
	Mon, 30 Nov 2026 16:58:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y359oQjb5T_2; Mon, 30 Nov 2026 16:58:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0498940653
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796057928;
	b=ovaya9hO5R1hPPrSKk0puUKyxWllEhiBUZGLp7K2wxCAZK+lvl+WD0YReXkEVPwPpAlC
	 9DU7Vof8F/ue2v1cDwwhFDyBqtjILrEZxIMRilAGyuHdXD1xDFx9sjRB/ronfkPCFaIsj
	 Zy3TlsSTwX0bvOzN1JjVxnr8z6IEAEd/XJ3Kcl5Cd/jMCxX0Lc0+Q0pjhSBLudIeAkQIp
	 O8cu71T4Z1GwSehCfJcSc0jmoid9dGksf62JZimiO06S9C68kYiLcKXmfk7NVWo2fqfGK
	 dRa+/JJrpDAWm5Up+4iQgAOoYKhD5f/lLA3hoehr6umUO4f68sdLU8rFBXy1MBhRPBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796057928;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/wxN+WKI27dkmWoqgxRn6JWXlQk1pQlucDnZbuNcS1E=;
	b=aWN+FAuCM0fMTcylD61DDTFbpfdTqnqcFQXUqfPXNf68yGMk85gEstAZlx+zOvfSCC2X
	 hKWXDSjWil9Nh7ByKYQGXgQyf5TNpRTGv7E8cnzujlZ9E7urHYU/8yxvtB8qMljRq2khS
	 BtbuJN9Zlp1p5Ma28IlyhVD4EbjOTLK1aXiEHPKv4aS/Ga+kKihlGnm1JAEm3yq+IUEz0
	 npaNQrgsyg/qGzNmYhl4kRCB2JKmCk20nzASqZTKG+mIx0qWYpr/CI1ttxMI/GDRMrnmy
	 GmVg4lYKtId5Bt7MO3I56DwG3C9Uyi3JChFmmRz+eJIqBqlJq8fRAQ8gjaAfvcttHvw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796057928;
	bh=/wxN+WKI27dkmWoqgxRn6JWXlQk1pQlucDnZbuNcS1E=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m+wxAhdmM9x4b7NSUxg4pKLszzcQRQQ4QR5Mhz5PG+kvc0UddVeC/dgVEhOjD1I5q
	 1lcnHlq7cMydJ6XAbV00FXnnYfN3oA7QgS89+nQpUHhr0Y8jpJuUZ6Q8DvTwhza3ua
	 Hl0Z+AfmmgNGJOsBsSoHBeORm80fB5byeZOm+dxVwtoLLy6tDnFldylYT+wJu8LP3h
	 D4WabTtjU25timSAUAuBG74UuqIed5ScbGYbNddmpLbxKMEL8LEuc8iqYpU7frQX4x
	 p5V8g6YOQaHQjqnH1jSsnVEQncPJq3ON1H5APavs9mz5+cA7bDwgsiI9zzsMdnVj2y
	 b634Dkxrk71WQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0498940653;
	Mon, 30 Nov 2026 16:58:48 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 28DFCD1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 16:58:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0EDB960766
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 16:58:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TiW3W1NF-LcG for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 16:58:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 246BD60721
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.11;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=KmXbLn3i
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 246BD60721
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 16:58:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796057925; x=1827593925;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=/wxN+WKI27dkmWoqgxRn6JWXlQk1pQlucDnZbuNcS1E=;
 b=KmXbLn3im4+WYymOnrURYgy4ypeESlmunle5Gr10DeHuLC4NuD3xqazD
 cXU22Etogn9PVxLrp/VpMN7um7DKeBYgTo90UtKlaCCB9wFGyMIWNA9MD
 EW6yoLtCheDW4L+DtOu/fNeVdL9qKG1p07OztOPJsfHGs80WOVRNwIjWH
 oTW5/fJw+AsdWMHrRYolLjSzSg3LX42NO1Ah/nxkvZ4d4YNxcqvNPFqLU
 xC9PurHbFEUM2J94bPgbMa1GauBwBWQgHCk7ffqHZS3l+qIof8CBkePSR
 xM7shxAqfX5nYK1Y2GhQZ/20lgSgM8snziCi4Qumc79asZ9TRcRJwXY/O w==;
X-CSE-ConnectionGUID: OePheidaTC+Y4PXYzk5VHg==
X-CSE-MsgGUID: cnzmnoSTQnubTY1g2IiuFQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4812267"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4812267"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:58:44 -0800
X-CSE-ConnectionGUID: 2rOqTRT6RWOO4uz4OqnSyA==
X-CSE-MsgGUID: szw9PUk4Rce71+XFtuHjOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="12876193"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:58:44 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:58:43 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 08:58:43 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.24) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:58:43 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by PH7PR11MB6354.namprd11.prod.outlook.com (2603:10b6:510:1fe::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Mon, 30 Nov
 2026 16:58:29 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:58:28 +0000
Message-ID: <bfef5114-2a39-45bb-b386-35f2a3b06de1@intel.com>
Date: Mon, 30 Nov 2026 17:56:00 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 3/4] intel: Copy the exact length of XSk packets to
 skbs
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
CC: Magnus Karlsson <magnus.karlsson@intel.com>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Alexei Starovoitov <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, "Kumar Kartikeya
 Dwivedi" <memxor@gmail.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 <netdev@vger.kernel.org>, <bpf@vger.kernel.org>, Simon Horman
 <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau
 <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song
 <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 <intel-wired-lan@lists.osuosl.org>, =?UTF-8?Q?Cl=C3=A9ment_Lecigne?=
 <clecigne@google.com>
References: <20261130123737.125432-1-bjorn@kernel.org>
 <20261130123737.125432-4-bjorn@kernel.org>
From: Alexander Lobakin <aleksander.lobakin@intel.com>
Content-Language: en-US
In-Reply-To: <20261130123737.125432-4-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0014.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::13) To DS0PR11MB8718.namprd11.prod.outlook.com
 (2603:10b6:8:1b9::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|PH7PR11MB6354:EE_
X-MS-Office365-Filtering-Correlation-Id: 8066ef9b-144f-4749-e90f-08df4f0327e5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|7416014|366016|376014|1800799024|261022105027099003|261102123227099003|261026140227099003|4143699003|5023799004|261021130227099003|261022075727099003|56012099006|261021135927099003|261021123027099003|261022115727099003|261026135527099003|261022113327099003|261021121427099003|261021133027099003|261028144727099003|10067099003|261026130827099003|261026121527099003|11063799006|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: hc2dcV8QYUYxvClkwH3EM4Ea7EQ8A//YN5Pb4uc+lNWw6ydDho71ppOlY/m/7uEJNXBx9tEG+hVk4uiAUKFcYbkba0g0xfS5bcowo/QfyM09arZNdQYKLQWYbqSSVFEVb47p34Osry2Oi5gMhcIaB+SH4wQHk+JJz3bTiU6DJohWGKctJ7g2kX06IaOE2ImpmzeZC5F54waCi/LpULXjTNcBOdXn9daBmmXXCYfccyqiUNWwg6PDj5Am+Y088bpb73HUUTnI5wTMsCLbCvMhQRuNleeHeezbIds30TKiUENHFDOOrVKyGcJnz/23vpTc+9mflrkIe1+baBL6ICV9+mseL/gxzZaY9q6v7l4lkOA+Y8yA4r4ejrCfI8ejM6fj5ak3DmJE8vO+sY2K6ld3Y1poGspkhjPVGyOzyL+Kc22TtGNFcUaqp08LtB/BLhLrzJktfJv8Oj5m18ubvm2XssXI3zQLXLNWMW0mqDdOv0vSYgu0iCSjZT9xTtSyS+KqCmoLTAVe+IVv34y23/uUshjC/KM2/HoBp3mr42s/GhuJhLbRIJuDWkIzmYN9hcP5xHQ6cpNSYv4KJtPjmcq7TgMLGQ0LTv/Avxutmh1QfumIpWXH/DC9u/QXRuAQEhj3Lvi2ob6MLo/R+76CIcWWJZ87O3t39Gk0Sds/w/T5KR4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8718.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(7416014)(366016)(376014)(1800799024)(261022105027099003)(261102123227099003)(261026140227099003)(4143699003)(5023799004)(261021130227099003)(261022075727099003)(56012099006)(261021135927099003)(261021123027099003)(261022115727099003)(261026135527099003)(261022113327099003)(261021121427099003)(261021133027099003)(261028144727099003)(10067099003)(261026130827099003)(261026121527099003)(11063799006)(261009223027099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ckJPVXIzSm5JaVl1akF0Smlna0hGNU5VcmFJNUk5QlJZYjlweExzS2U5Zmh0?=
 =?utf-8?B?eWtDR0xwZlRza0VtUDBsODhsQ3VzUmVOQUZSeGoyWUVDdUEzK01qVXpaclcv?=
 =?utf-8?B?Y3V0UjNRcTFWLzg2N1UxR0lMS3hJRW5VTlZHTDBqcGFkQnAvTGhuTno0cUpt?=
 =?utf-8?B?TmdPTnppN3dkaDZTT2h6TENjNUlGNGtZKzJ0L0dHZmNQWUQ1SENhWS90V05q?=
 =?utf-8?B?TjZaSHQrV2syaE4xSHRHZ3d1ZG9pQTA0UkpCTDF3eXQwaXB4djBjM280VjRx?=
 =?utf-8?B?Tk9VS0E5akFWS2d3OVV2dlZBd2ZubkMyZTdMTHcybS9qZkprNVJZYmhwSy8z?=
 =?utf-8?B?aXlLTmFlWWxmSkdtQjRMYU44YndQcUNIZDZxWjZ1bVZZTlVUTFA5U0VtOG5k?=
 =?utf-8?B?R205dmVEZ3ZLOVgveU9pdXl5Slp5ODRBVkM5TnM1VHJLRGsrRWFkeHgxY2Iz?=
 =?utf-8?B?SldtMVc0aXpxcVUxb29iNnhIa3Z0K2NMR0dNd3lrNW1qaHNuVXlsRHQ5OXZv?=
 =?utf-8?B?eG53ODNReW0rK2VDbEhkTmxVdkRzTmJpQitDdzBaVjBPTWxXbGJhUUNzSmhX?=
 =?utf-8?B?bEg0SEszM3JGbGNGTVV1aForY3d3Y2VRZ3kvTzFkUTZJVEgvRmUyOWtZQWZT?=
 =?utf-8?B?TlV4QWQ5blNUZEcwMGNhVThoc2k4SUx6NzVXUHRzYTlubjFpb2xLTlBtMXE0?=
 =?utf-8?B?dGFOVWxuM2dnc1N6SXNDMFVzUXZCaTZxbEYyR3ZNZE9kOW50UnJLazdoOVhN?=
 =?utf-8?B?RWR0YXVGQlFuWE44MC9yQUNNaUMyNlREaGxOckVkb0FtYlMrOWFVNGJ1SzA1?=
 =?utf-8?B?TE5waEQwa3dGWGlzdzBsQko5eXpnaUVrcG5peWNOV1RTRHBuSytGNldJVCtj?=
 =?utf-8?B?Ymh1UUpOTkVhVUVKWmtPa3ZUZ09CTEFIUGpNVHgwQzRqV0VNTW1EaFdKSlFz?=
 =?utf-8?B?WHpETWlvSk1WZHQ5ckRuQlV4bTNwcmxjTFFFdWQ4VG1VbVRGWndSK2VUMldK?=
 =?utf-8?B?OU0xYmtNaXdqay9MNnkrS1BOejFBcXRvWkpPekUvb2htUzU5U1hNR3hQdnZR?=
 =?utf-8?B?VlZVT2ZxWVN0YXdTRytsKy8rdDV1dENUQ0VRNUtWajZpa0s4WkN4SG1JRldI?=
 =?utf-8?B?Z1NYYlBTMDVwMmZSK1pEckU0REdBbkpUTnN0MGNOQVg2Qmo1YXFpRUZJeFFH?=
 =?utf-8?B?QkRDd3VNYUtKanNIa3NBUE1Fb2xPZ2tzOEQ0eVZycGRYNmpyMVJ0clk5R0VF?=
 =?utf-8?B?RGVJQWp3cFBmbXcvdFphOTBSNEp5Vmp2ZnAvajN1SGlxcWdOM0hqSENFU1BX?=
 =?utf-8?B?UWExam01ejNCSkNZck5sTGgwTmNVUVVFMWtDenpxK3lFWXB2VkJiNFdRTGhW?=
 =?utf-8?B?M0NWa0V6eTVhTDZVN3lmVnoxZDdRNjhYUWhvMDBXS0JobS9MWmNXWnEzdUhk?=
 =?utf-8?B?c2ltcHdIdlJLOGN3NkJQNk1CSTdvS1BzN1gweGttVXd0QUE3QUNhcy9PL2RG?=
 =?utf-8?B?NjY5UGhsdENsT1UwZkpuTkFzSUhJTUhvenRGOGxyaHJ1UzlLMWFld0JUQ1E0?=
 =?utf-8?B?TmlidGFWTm9BbC9FbWxWK2pVdWd4Rm04TGtzVG1YZGdncGZJRkRMM3dSZ0pN?=
 =?utf-8?B?K3Q0V2s5T3lRdDRCNUs5Mng1M2p0N0VjL0Y4NnQ0bytZVWhpZnNDenNxMElM?=
 =?utf-8?B?bXNHdGdWdFQzaHFoRlR6clY2RmR3MWRWdUJ3RGNTcVkyS2ZhcDYxelpIaEhl?=
 =?utf-8?B?RlBEYW5HNTdzMjZhclFXa09LTU8rOEJ5cGlDRjZhWk9KQncxRlhGT2dWOXRC?=
 =?utf-8?B?UHNkSElUbWFxMjU2YmNwTVVLQ0Y4SzZqNnNVZnF1WGRyVEN2dmVPYi9LMG1z?=
 =?utf-8?B?STlMUFd4VFJZL05iaXJGMzhLTjFQWmEvam5SV1czS3kwemZtTlliUVNTQ0dG?=
 =?utf-8?B?THpUT3V6dTRwSldkYldtY2hqODB2ckkrY04rdlhxZGZYTCtIVEN0S0ZhcHo3?=
 =?utf-8?B?WW5mdnBVWHE4YThRQ3ZXWmJlcXRTZEEzMGRyeUc4S3hFUkh5STFERkM2bGFC?=
 =?utf-8?B?MXMzNkRqTmY1SlRSem1PVU9kYlB6RFNVMHVFd0JGTFI0Z3hwWDdWd2pjclow?=
 =?utf-8?B?ME9Jd0dJNmp3OFB2Ry9Ya3poT2swMi9mWTA2a2V4UHhtMW9XRDZOTTFGenZy?=
 =?utf-8?B?UWVNU1VVcWFocGptYlcvRWVaTXFJSXZPMWxJVEVGTkd3elNoekQ1bHJDMGwy?=
 =?utf-8?B?TnV3eVJQZVBsL1V0QUpEa0ZQdFJZZ2FYbEhKZTVkSm53dVBjSWYwTC9mT3Mx?=
 =?utf-8?B?NTAwT2JjV0d5VFJXWElrdmZGUjNNcldaMHFoRjhXcituUmRXbDJhOU56bWxI?=
 =?utf-8?Q?Q5D1fHrSKzJI/V1E=3D?=
X-Exchange-RoutingPolicyChecked: bnbKsBzJ8V4xo9KgB0glX3fiCq7XU/RBlkCq17u0oTpToCAlELDxyPLMQBFejIf0sLGCnC6HsMOUkGwlNP+WK0qa7Mbh74qhx4BhnJ3kY8knZB7PFTOczfV6/fbkAGOdPFbhqfUl3znjP2DfDEuhhKa9XrjU5jTYijCg2y99Ts++BvMG75NG64KkF82d4ULvEcZ4xeG1PFmprByczZmqtFHkK6AqwAIMv9MVKa0dciRncuVPUoj/kqGxxWXhCVILPXYymiA23AFcXdYBim/fCDCTqT0aqoujmshm0/fhJbI+GCaKlgYH7KDBDqm5JgQCogIYdlfbDhPAGwISp227ag==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8066ef9b-144f-4749-e90f-08df4f0327e5
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:58:28.6835 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4wN4ASA4/Ig90rLUPcE6le0f0nkFb2Waa7JtK5bwpCmmEuycs3eMC3cRR79AcFaeQBPE+5M6phbOMJFTeGlX2dBn60HUHbl1SNhBQTK8lYg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6354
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Björn Töpel <bjorn@kernel.org>
Date: Mon, 30 Nov 2026 13:37:34 +0100

> i40e, igb, igc and ixgbe copy an XSk zero-copy packet that the XDP
> program passes into a new skb, and round the length of the copy up to
> a multiple of 8 bytes. The copy then reads up to 7 bytes past the end
> of the data. When the data ends at the end of the last chunk of the
> UMEM, the read hits the guard page after the UMEM mapping and faults.
> 
> On i40e the device can already fill a single-buffer chunk to its end.
> The last patch of this series lets multi-buffer pools and
> bpf_xdp_adjust_tail() reach the end of a chunk on all four.
> 
> Copy the exact length.
> 
> Found by an AI code review agent in review of this series. Reproduced
> on igb in QEMU. An AF_XDP socket in zero copy with 4K chunks and only
> the last chunk of the UMEM in the FILL ring, and an XDP program that
> adds 4 bytes of metadata, grows the tail to the end of the chunk and
> passes the packet:
> 
>   BUG: unable to handle page fault for address: ffa0000001048000
>   RIP: 0010:memcpy+0xc/0x30
>    igb_clean_rx_irq_zc+0x8a7/0x1520
>    igb_poll+0x1039/0x4f50
> 
> With this patch the same test passes.
> 
> Fixes: 6dba29537c0f ("i40e: respect metadata on XSK Rx to skb")
> Fixes: f322a620be69 ("ixgbe: respect metadata on XSK Rx to skb")
> Fixes: f9e61d365baf ("igc: don't reserve excessive XDP_PACKET_HEADROOM on XSK Rx to skb")
> Fixes: 2c6196013f84 ("igb: Add AF_XDP zero-copy Rx support")
> Signed-off-by: Björn Töpel <bjorn@kernel.org>

Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>

Thanks,
Olek
