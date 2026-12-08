Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2251606A32D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 18:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wDdS6mIJ;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mXn8VBsg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BCF426088B;
	Tue,  8 Dec 2026 18:02:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rYVSrn00_3R0; Tue,  8 Dec 2026 18:02:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D5E69606E7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796752977;
	b=DPPnTF8UTcjhizJ6H5hoKO8yf400bT7hqhE9iSGsetDL7M9w5Qz2q5CcpZ42pvYG3t9M
	 e7kuFkT1aTCHp4SzC1inqW7QtPmjfR56kneP6vZD7Wcj2mTznAF0OgGoZ2qf1N8eaQUjR
	 tuVg2ufPFEDchFtAkqvWrlMszYDgPumLSEsCim8vYCeWnPrj0dEpHmk8mqrziIOX/Z9CO
	 dLg6NPYfvG/lxS3uPQhxgS6yyd4rVzmkvkIiieKLhwiB0Gi4+C+mrcQWrvl8cyXTBIRRo
	 rBUkz+yFgPBJfFB5Kc5JFwmlZXVe9Gqn4fGmZWptGF2gI7ftD3MD36Ia5S80mvrQ8rQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796752977;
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
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=kHgdFsEKpVTzvSl3EbbbX4qXnOpWwtBNnfkIo3hDdfI=;
	b=rx+92ZIs8AtFXllj4Tc+MGvHDqPceSEuR4qOg2VKPBJf9+cnMMJFEDcHvRcy5mY+ttND
	 mV22R/M7NVnnUEvU4C706ri1tZ/Zk2CPHFSEdlzNYlgjegMUGiLVpNePIxGq/jHY80kbd
	 iAc2EMzCA/17td8/LOH9/ekwHLJ7MCLKNCB+gN23d5K0h4IdM99W/JYYQEZKaQ1B5sirJ
	 K9buTOfvgQceAXeD6hFJGyeK7h/VBaBq3uAu+pSY44N8JM/yFO3xhDSbc/LjEC7vXblrh
	 EzTdzXt5VAEe8Ej7f7bjsgGvUDfI5GNLVug852c87XMIqguzAFhq2aV0zS0fPzRGh+g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796752977;
	bh=kHgdFsEKpVTzvSl3EbbbX4qXnOpWwtBNnfkIo3hDdfI=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wDdS6mIJ4haWX48phaxh2unHs09vdRbvYMQ32i5ZvbNcu/sV4WYELBs4PiGbzfttQ
	 NheYqXH4/KLer2KthHzK66fc8AMH2BFhCQA1hhwq60Uv6mQDFB87tRN67rFJiF7Osk
	 q4FHvDWT/x/f0AnZqhOChi3HsCNlWgfsLS5KuN1NUxv3sndmqg3ez+DtdP+B18OT8B
	 CDKkxmB9i+rIhu8PVFE1wkO6axsTEGWWfGCoIg1t0lw4qt57VoI5fHr0s5bd1u3Tvx
	 jCYSrG+ypAR1z9IbwFipE+9zS7jZx/l8Umv8kMB6QbO/879lEmNn5yZIY3AloO3eaO
	 AWzMEwh08iD2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D5E69606E7;
	Tue,  8 Dec 2026 18:02:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 13F521BF
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 18:02:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EDFB74059A
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 18:02:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UurB6IOfhdUP for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 18:02:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 37901405C6
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.20
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.20;
 helo=mgamail.intel.com; envelope-from=przemyslaw.kitszel@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=mXn8VBsg
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 37901405C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 18:02:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796752975; x=1828288975;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=kHgdFsEKpVTzvSl3EbbbX4qXnOpWwtBNnfkIo3hDdfI=;
 b=mXn8VBsgfLf1j1ulpp3QCtsVsXRy3htlMbRzShGcZSyyLCKDO9+KQxeo
 mxL0C+ZT0K84zvWMWh7Wz1Vs94FlVGcY4CLEECHbJZX78cDnNPbpOpsgc
 uvJoVieRBIwOhMo/l77ckB1mlw+sH+vASUuxIwe99mIncPpc3IxlezJyO
 hO3XJhsJgJiz2ejuPJDoWIs27orDlKUjiTYrIqF/SSvsww4h/hzPpDp/h
 odWJWcf9brbau4On3Q2f5DDPWeMED9l9lbJf6jO1kQNS8aRqrKpfykqlW
 7JiAEdbCb19TJ7Wz9m7YXcr6M7RLn5t7iW5JjgLzX3GxdHYrfSQn90HLQ Q==;
X-CSE-ConnectionGUID: pREQ88I6QhmC4BCO5giLZw==
X-CSE-MsgGUID: xciTG2tQQT6aq2J+Kqk86A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5751990"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5751990"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 10:02:54 -0800
X-CSE-ConnectionGUID: gcwI+ajOQ1CVAT3MhT8LcQ==
X-CSE-MsgGUID: kXgao5FUT8+USzf+8rX/wA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14845108"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 10:02:54 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 10:02:53 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 10:02:53 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.60) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 10:02:53 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by SJ0PR11MB4797.namprd11.prod.outlook.com (2603:10b6:a03:2d4::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 18:02:49 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 18:02:49 +0000
Message-ID: <e3c74600-54f3-4b3b-afe1-75354636e78b@intel.com>
Date: Tue, 8 Dec 2026 19:02:42 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 0/3] ice, devlink: fixes needed for XLVF
To: Paolo Abeni <pabeni@redhat.com>, <netdev@vger.kernel.org>,
 <willemb@google.com>, <jiri@resnulli.us>
CC: <intel-wired-lan@lists.osuosl.org>, <anthony.l.nguyen@intel.com>,
 <donald.hunter@gmail.com>, <davem@davemloft.net>, <edumazet@kernel.org>,
 <kuba@kernel.org>, <horms@kernel.org>, <andrew+netdev@lunn.ch>, Petr Oros
 <poros@redhat.com>
References: <20261202124956.18277-1-przemyslaw.kitszel@intel.com>
 <253241ce-bf42-45d7-a84c-6b7ca3f8d0cc@intel.com>
 <17e30043-cb98-40cc-a41e-fa01c302c338@redhat.com>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <17e30043-cb98-40cc-a41e-fa01c302c338@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2PR04CA0073.eurprd04.prod.outlook.com
 (2603:10a6:10:232::18) To LV3PR11MB8508.namprd11.prod.outlook.com
 (2603:10b6:408:1b4::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|SJ0PR11MB4797:EE_
X-MS-Office365-Filtering-Correlation-Id: afae20b1-965f-4302-5832-08df555577ff
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|7416014|1800799024|11063799006|4143699003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: zX9of0gMtRFNoAm/onObtxQW+AI9LSHeyJgjyoxgePRymWtCdYaWYVqSNbdt1/yA/asMbbQJTK/Hdl6capdV5A22GhFA2FZiepuVKZ5EeAdPFOWP4nPvC/zuDCjbkUtI/2wa4YIgzyf8sHLiOSyVFtatSAUZdGmVJCZBHGo8uzGfTwVwe7Dpr4ylqXgyRx1D2O5fdIFKJ8NE/2weBiwayV9dWuSlFpSnS9+RkDaf86kBre06WeSKaLIEIeFvuV5sMfcfXyi8/HFqbOYsvbbR3heCAIqnhZiy89VNF5ft9ehOGLw9OJmj3qUjGl1Z3tJWizUz1DMA5A6t9BW/rVS8lhojc/k1uZ9s5hdSqQDjrv2lRNDsjvef/eTNMSxN4Z6z2vkFh8n1GUifjhVhzqXuH0OMZxR3xaUPJNElyuGLukkYF0kzVKfz4IiYv6LlHer2a6jlP9BkNe4jZJelkNDNA65gIZOI1OTljml2T1a8dSjFRSSRSzcZtqOOpFfMx/Lf0tD1sTWZe3q+5Vstefy0mGKFj8yX9jXLNmRksRWlvdJfATY2XRZOfN9Vmlzl1xo3nkc2JzWdFEXyVfyC9OeDvbLYaKEQhokcbSgUu9cd4B7oCZUCe1yfUEbNpngXRHfd9Vj1nm6+D9aMp2V8Z5zJvPLGZi5muNWmLYMasmTQ/eA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV3PR11MB8508.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(11063799006)(4143699003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Qi9tTGtBUkQxcHlQRUF6eGRDVkVnQ0haMitXeGVlVTk2eWNraWNmZlczNmdu?=
 =?utf-8?B?YnBOR3JtWUU0OXNFT3YzYzdQbWdDd1lReTJuT2g1MUlhVnY5WG00aWt4NTZm?=
 =?utf-8?B?ZFNUc01CY3NmQ1BBa1U2ZHh1bStjT0NPeTZ0ckpmMjF2YTlMSWNBOSt5dE9m?=
 =?utf-8?B?ZTdTcmU3eHFQdDFLaXdKK3NBZnB6T21lN1ZweDVZdmovR0xRdTRxWjJCS25O?=
 =?utf-8?B?VFAyRXlZei9IZmNMMnVrN1dreXVOTzZ3dHE5bzJpWFFHbWNzbGNObjdiUTVl?=
 =?utf-8?B?UDZnMVA3dk85Z0d0SzhxWXBSZHVSSnZaNll3bFQ2SFZrbjFNRjJOUUpiZkxm?=
 =?utf-8?B?YzNTWVhFcFk5VTZEM0FwT2hiR0JwbWtIQnhXQTRLUEp2VStuMzdvNWkwZ1J2?=
 =?utf-8?B?bDYzS3lYdko4Sk51NTVHSm5tdGpCclVFUXNjamlRSndmVDBPcldiYitnaCti?=
 =?utf-8?B?VG1JSXoxRDZhVjRkeTN1bVlveS94WVducUxUcDQvWFo5YWpyaHh4WDdQbmFL?=
 =?utf-8?B?cEdZQjJOalFQWnYzdW5MeUQ3Z1Z0MS8zOGRBeGhmRVQ2L1RnREU3Y2JZbEkr?=
 =?utf-8?B?dTdOeDZJS3lKbm12OUFvSGl6VWhGazhRajZEZC9kdktEbnlPWTNGMmlxMTRr?=
 =?utf-8?B?OTVRdGhadkU0cytTUnJLUFcvQmJFTHJuN3RkTzJTVHhoMlFYTmN6dHFYcjV5?=
 =?utf-8?B?R2d2T3lMdWRaTmp4U01OYlRkNldWbFR2dEJaMnNVWWJBdzUzcUUzSGc4bTBt?=
 =?utf-8?B?cFRUaHZQNU5tYzFCMUtVNXdLeU1laEVxQVA3QzF2S1BkS2krOHdDVVU1Y2kr?=
 =?utf-8?B?TWxmWlBRNjYzZkRMdEhpSEpZdGdZYlNjUzJwTFkwSEk2cVZUa2RGWjY2VHVE?=
 =?utf-8?B?WXp4VWVzUjY5eVFPbkdBZHN6dzMyN29FU0NKcGtMa0hqcEJ4VnFVRnlOdmhL?=
 =?utf-8?B?b1ZGQ2FBUThCQ2RmMmlkSUJieksxcUpXSkdyUkRtWEtCVDVxWHdONmlldU0r?=
 =?utf-8?B?TWFBSGRCNGV4YWM2MVJndFFONHUzazB2UXhNeHRRVm9Rc3R3Z0Q0VjBRUkpr?=
 =?utf-8?B?S0tjZDd1a3lPV210Mlo1VjdkNGg5QXgrN0I5NWlLOEJNdm9QL2hNT2k1M05r?=
 =?utf-8?B?UFZwdnNpdi9PdlJydWdFN25PMUdaUlFpdUswUUtOZnFlemJrM0JTQUdqOW8z?=
 =?utf-8?B?Skc1cjJQcWtodXRmUllnUFA4OUxGUUdqa2pDRHlCNTBNVmZzTmJ6Tm5ZTUtJ?=
 =?utf-8?B?bmJLS0UvUDNqa1hJWEs4YnZyVGJvYWo2N1ZLMHc2YkdYNnVlUDNNVWwrS3BF?=
 =?utf-8?B?RzRQeGFyYk9YdFdOZzJWMnhzbWtVQmI5UFAwWFovcHd0eHNSN2piZ1BBRWxB?=
 =?utf-8?B?bWpIYTNibDRYanF6VnBKczFWZEwyQlZhY0pPc2RkOHJ5VjdqeDZ5V1pNc2xZ?=
 =?utf-8?B?b2VveHg4R3NKQk1qU0FHQXd6ZDVEOGxKeGxaWEZUQ2pxTnduYWY0RVZabENw?=
 =?utf-8?B?WHErY2FCMXBjWWQwVm0rYVVhZGlVM1lrTkJyRndHRjhKSGlPS1pub0VaUGxZ?=
 =?utf-8?B?MFVwZHgyOWk1SlkzdlBUdkhCS3ZEamhMMGNlWVJEZUVxc1Q4SG14a0M1dm9h?=
 =?utf-8?B?cUxBZDgxelo5SWhFUUM4MzB6emYyZjdLWnhIV0E3ZHZzV1N6MjVhaW9kZkZr?=
 =?utf-8?B?NGpYaUZRRmY1dWJMcjM5eVk0VDNqKzFKdUFVTzVVODRrcEN6S3Mrd0tFNVBv?=
 =?utf-8?B?enJ1VWJZcHZrQlJJRFhKZnlYREUweDBPQmZQVGpBeHlqaTNnZTI0M040Y0tS?=
 =?utf-8?B?eDhzL040N1Q5Q0E5dDl5VmRDSEhUSXczWXp3cU8vdTR0Q1Aya1dMOGFURG42?=
 =?utf-8?B?TmNPU3VoS3RFZnJNMVFzSU95bDRFMFNYbGl5d1A2RGNBZjNlZEY0ZFdGRTVm?=
 =?utf-8?B?VVNoNTFMUiswdmdpRzVyZXc2MC9heEZTVUhtcVVHNUlsQ3BseVZvNVJCeEV1?=
 =?utf-8?B?TUg4dWJuUVVsdlZWdnZuTWNrcWFodUtJZFpsQVBsVzl2blV0RjdzcFl4Qmtv?=
 =?utf-8?B?aGdieVlIYXJiVFhyN3R2Wll3TlJmczc4TXdSd3FjejNwdU5HWWIrYXZMSmxz?=
 =?utf-8?B?UVZKN0tyMnBVWlBGQkxMOFFTbnpsZCtWbFBEblFJeFBrL29TRlY5dmtzMlM0?=
 =?utf-8?B?RmNFSUhzczlaR0owK29wbVBSam10QlEzOFRPd0ZuVGZld0kzTW5xNE0xQzVS?=
 =?utf-8?B?RFl1MzhXa0tmRzZ2eXE2WTE5OWljL1RRL3pYMEpRSUYzbVd1b0dzNHlPQjRZ?=
 =?utf-8?B?ZVQzTUc4VUx4WjdyblF3SDhEeTlxZThvN1NicHZyYksxSzNnQnFhRU9hb0c0?=
 =?utf-8?Q?GnTcj3IPlPdCTYtA=3D?=
X-Exchange-RoutingPolicyChecked: ZbOp0LO9ZRLMDhBQx0mzMSE2U/hom52rXSbpPnBe2lR+CGIbkdFY8kUniE/YJ9RqqI1DfypfZtDT3sBZisibaa+tpirPtaB1+1NKMekwa1fS+/uYvpJBksvoJBb68jufXrrHukavaqbjd9agdNc9MPLeXd19JTl+9DrNPXjopYI+cpMhFxbRLhVguM1YiC2y03tdQE52h8PEebIdPQMt5P9gGxKm4yFF/CeX2+YNddWeY/gszYbBDNb/xitSr5fGbZRTpmhNPQBjXgnISoPk6hMEitUVk/2mHD3tg4q2xPs+zbiQu8q9+EfebMjsbaU4hsZqi+knKew26bLe5hI08w==
X-MS-Exchange-CrossTenant-Network-Message-Id: afae20b1-965f-4302-5832-08df555577ff
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 18:02:48.7456 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: F0rnLdUjcLDuC+413abJ653JsiKucSav5UPqHIqpOlLU/0Cm64upKIUICnq9DXrT1qySlRkBDNawdHj6bqXxCSD7tshYQqYNbhxwvgV/dzo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4797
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 3:27 PM, Paolo Abeni wrote:
> On 12/4/26 13:53, Przemek Kitszel wrote:
>> On 12/2/26 1:48 PM, Przemek Kitszel wrote:
>>> These are fixes for problems that are already there upstream, found
>>> while working on the XLVF series for ice and iavf (more than 16 queue
>>> pairs for a VF) [1]. XLVF builds on top of them, so I'm sending them
>>> for net first.
>>
>> summary of sashiko feedback:
>>
>> ice patches - no/or pre-exisitnig only, please merge as-is
>>
>> devlink patch - too many bytes allocated for same netns handles (8B),
>> please let me know if you want v2 of this patch or its ok now
>> (more precise allocation would result in more code ofc)
> 
> I don't think a repost is needed for sashiko's sake, but IMHO patch 1
> and 3 should be moved to net-next at this point of the cycle.
> Are there any functional dependency between 2/3 and the others?

all three are independent between each other

note taken for "late in the cycle", apologies

would it work to merge into -next tree from this PR or should we resend?

> 
>>> Patch 1 fixes the queue count passed to the FW when ice moves VF queues
>>> between ports of a bond: only the queues with a valid TEID are filled
>>> in, but the command got the number of all of them. Reported by Sashiko
>>> on XLVF v7.
>>>
>>> Patch 2 takes vf->cfg_lock while ice changes the MSI-X vector count of
>>> a VF, which could race with a VF reset started by the PF and oops.
>>> Reported by Petr on XLVF v7, XLVF also extends this path.
>>>
>>> Patch 3 makes the devlink dev messages fit any number of nested devlink
>>> instances. ice already nests one for each subfunction in the devlink of
>>> its PF, and XLVF will nest the VF devlinks there too.
>>>
>>> Known, not addressed here, as XLVF does not depend on them: the MSI-X
>>> change remaps the vectors of the other inactive VFs without their
>>> vf->cfg_lock, and its fallback to the old vector count, after a failed
>>> VSI rebuild, can fail too.
>>
>> sashiko has not bothered to read the last paragraph...
> IIRC sashiko did not propagate the metadata from the cover-letter to
> the individual patches review, at least up to a little time ago.
> Guidance to sashiko should be provided on a per patch basis, after
> the '---' separator.

from my practice it very often ignores that part too

> 
> /P
> 

