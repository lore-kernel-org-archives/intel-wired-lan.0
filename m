Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76BE9606A32C
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 21:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=MClHODhV;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U43WU0Kv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5366450807;
	Wed,  2 Dec 2026 21:48:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 84qJG7NvJTk0; Wed,  2 Dec 2026 21:48:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3EF5E50802
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796248118;
	b=Xnop9KX4Hm5aQ7DkbAATZQMZb0kP2UYqdKDEhMLXcSJ8RI5agrWvw9WBCPfeaSmM/9l7
	 3ZwnXh15RBZqWLczN3TBsKaCrYhhUnMgS1McbKA0r+40LTrt+ZHrrt4+yOwygVo/8qU8q
	 XeWIim0+jMIgvRS45GAUkOEV6BomUFxea1Eqajft/wmqGrt+hx5X23dPrdy1FurtPW2it
	 6lHAJo7WlFx74JNR85jt3yCgeQRr9HsCU2As82lChqO5tiNdzSD04mMMNXK+Qwrogs+6l
	 Cx57lzeE2PPrfylDF7pStQ/eThyJceAPhMGvqgQXBi6GGwmfWTkURtYP9Eks7VTB0fQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796248118;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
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
	bh=wK3cTxFvZuFeH3lCQsMbKjh5lItqKdv7jtmkEsXM2tU=;
	b=Voo8C4TZH/fTzbE8+UAoL2BEoj22KS+WEFJxuqP/cssgJQNYj0TtxB7Wbd50CMLnq7FS
	 Jsby3UfCIcys6XELQQggbaFgEpJ7v5aj8Jazyi3Ft0E0KUwQIE2eCz+RJlKS78feQyTTj
	 pN2bs4SDKHHKck0H7iNdI/rQzQ7iei7GUNNY2Y/pY5qoaPUUIs4w9OlU2iWneIr4wIpFO
	 as3jTfI5g/Gih7GPBip3WrFPayHrZsEE8q2EEWfqxpGl1Zr3RXKJ0NcVlMvvXEY77ukK4
	 S/LcGq/8hFAsypSYYLFka5s80G87v2NrgE8r9OrpTeEnEX4dMcNyrdwhhnNuW36rxcA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796248118;
	bh=wK3cTxFvZuFeH3lCQsMbKjh5lItqKdv7jtmkEsXM2tU=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MClHODhVj+nbBO6KoB8SEzlSo/AQrvdpKNzjCgakexTw1In8FXdKzEBTIqFyfGVy/
	 mEBI8X4poufXruFgC88RMgmwBEJKuQgU2ffAkC4nzGz/BdN6k1exlmXB/FFf+7CV/n
	 wFVoH27AmRKw2Ar5nTB4WbTFss8aX4j9lHhJkNJn8FcbZyUMmOMJ0jBIoNvjSr3H1m
	 WbHp01/B9b+IsknI0qJ3klqzE3/9MkN4MfqnpfOlC6ZCdCX7xD7FJQJd4HQU3lCKfD
	 JIUxvs/sXa9TWbN93frlygniUw/Xo+JeupZMD/E4XWhPQ4u+ERu9XdGhP0Vu2GzJm0
	 /1LrjQOe35jDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3EF5E50802;
	Wed,  2 Dec 2026 21:48:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E5ED296
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 21:48:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5482D400FD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 21:48:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tYAa_s59ZAPE for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 21:48:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 05B564007A
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.19;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=U43WU0Kv
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 05B564007A
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 21:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796248115; x=1827784115;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=wK3cTxFvZuFeH3lCQsMbKjh5lItqKdv7jtmkEsXM2tU=;
 b=U43WU0KvlCDqrNZmRx7sFByWcwHy18eh4oE5MRhnuagwns5ymli4kG/i
 02Jzj6vMcBb0C7I0lIu7NVTF+fvkIB1iuHWccZwDhmcNqtG67Cno2JZgr
 maTYx3lzOJedGNZhTnsmaZR2e8g7ruHwVAN4jCKIUUpN9p9PHf97AcBfN
 CYQaWl/rcTmZa1eOABy1nCraNxE9vlNisQUTSn9V5XK+9em6InYMVjulG
 JvJ2EcMcoaS49D6EitAVvlwaEa2zObBREB0VMyEQxKa3vDvIzmvel5ps/
 U/2AXaZ56Yfh5lpS8vWeAwC8iZT9Z68pIMyz3plymt1T49CbXKVAr4nm/ g==;
X-CSE-ConnectionGUID: 73LwKdXqRjygUHxh/fXEng==
X-CSE-MsgGUID: gpAVQwWlRiyex2/ij4uLYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5262944"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5262944"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 13:48:33 -0800
X-CSE-ConnectionGUID: 1yn8/I/qToCaPiQLNiamog==
X-CSE-MsgGUID: 2DKmd1wnQw+zbUEY+SLAOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="14151040"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 13:48:32 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:48:31 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 13:48:31 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.33) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 13:48:31 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by AT6PR11MB072844.namprd11.prod.outlook.com (2603:10b6:170:10a::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 21:48:23 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 21:48:23 +0000
Message-ID: <8a0c9365-87d0-4491-8219-a4a916615921@intel.com>
Date: Wed, 2 Dec 2026 13:48:19 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v4] ice: fix Tx hang dump using stale tx_buf[0].skb
To: Matt Fleming <matt@readmodwrite.com>, <choiniere.vincent@hydroquebec.com>
CC: Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 <intel-wired-lan@lists.osuosl.org>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, Michal Kubiak <michal.kubiak@intel.com>,
 Wojciech Drewek <wojciech.drewek@intel.com>, Mateusz Polchlopek
 <mateusz.polchlopek@intel.com>, Paul Menzel <pmenzel@molgen.mpg.de>, "Andrew
 Lunn" <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, <netdev@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>,
 <kernel-team@cloudflare.com>, Simon Horman <horms@kernel.org>
References: <20261112-ice-tx-hang-dump-v4-1-9125f687669b@hydroquebec.com>
 <awg6SPDYG8JmfzHT@matt-Precision-5490>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <awg6SPDYG8JmfzHT@matt-Precision-5490>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0339.namprd04.prod.outlook.com
 (2603:10b6:303:8a::14) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|AT6PR11MB072844:EE_
X-MS-Office365-Filtering-Correlation-Id: a8cef9d7-615e-4a48-7704-08df50bdfcc6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|366016|23010399003|5023799004|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|260925021311599003|260925021911599003|260925022911599003|56012099006|10067099003|261102123227099003|261022105027099003|261021123027099003|261026121527099003|261028144727099003|261021121427099003|261022075727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: lqndBoD2N6FGbpItZdV7owtNCB3jC9dJfC2HTrTFBHpF65/3jfjKWCdZupLyZQV3qFS7V6T+h86MfgXjIu9YkWIdtT5xtRjGiqTEOw0Tbq7B3mgv0gflNhHasnNpYIninXkonPnSEHpCTTWGrJZMBI4mMC2XZN0bsaiU0QHFlpRtmpqd4OVMM44MRn7fXZlkr9QSw158LklkdktUWHnR2KVt8BJozpBfsbvtd580NMq/RhekFcz7BpIt0Eq/G5UiE7Nf4PPU3J5Forbtwv4tX3N9pIyAsBLmpWvcsYlhiLvnO+O7t6s3KG1jL4e0E83K1XAvVjmDTB41jMaw5euVvOU6FwKJQGdp2NoYqLgjQYG/woiggrs+6Z6bupnmpg1eLFxbA+IUQ6TwazY8wAy60JJsS6fo2d3hg3qZIuEBYq7rfEHZYVB9QG6cRVWVSopKkGVLDxH+yvW8ZnHkgqjwP6YrT82iZGQdhyKWcv7TEM+aE7vHs0WYVn09pNzI1iy1J1OiyeT9jnk8ed19KiCc5wGGFo7wiK8tTZW0rYJfdqRUqT7VwaGhl63df3PasbzVu//P+3IiDg7aMRxXLX41No0uJEjfWpWCAQPHh4OS6tQLRRpxaozic8zWNV7rL6W+
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(260925021311599003)(260925021911599003)(260925022911599003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261021123027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aGRqMGZTaEhBWWd0RVZSMWE0MXMwcHNucENtd1pIWnVzQzFPbzVNMlFJMkxu?=
 =?utf-8?B?THdyZTNsYjZjanJJM1NFajVSb2hQdCtGRzBHeXZ3cjJHa2JicnVkd1AxMGJS?=
 =?utf-8?B?MGlzK3ZoV3dhcGtlWi9KaGR6cUJiSjJaSVBzOGpHcldIb2kwcGlQU01tdzlQ?=
 =?utf-8?B?MFZadW1kOXJhN3AxY21DbEt5ejBySnlROEVYUlFlV2RYMkNYemdWM1R3WGov?=
 =?utf-8?B?eU1rU2JTemJvSkl4SjBTcllmUHZsdW04Q2J2RWY4eDRBeUdxOFNxUk0zT3RS?=
 =?utf-8?B?TTBTaG9YbFUzVXlUYlRyS3RRSTNCVTh6OE81RHpxb1F3bTc0RUxHbUg2VnVG?=
 =?utf-8?B?dm9CWTR3WXpqSFNaN2hKdUVSbU1rQnVZaDNxWGRWKzZFK0h6aHNXN3JGbWJI?=
 =?utf-8?B?eUN4RjBnUGROaEpXZDhKVnp2ZUJGNXNLUnpvcmxjUXY4NzVIV2JZWlQ2Y3g3?=
 =?utf-8?B?aWhqNkhRNHhxckRtdDJQUGRuQVg3SVJ5U096Y3R1cTZZcnplRFZaWWM0R0Nr?=
 =?utf-8?B?bUNiMFU4S3hoOXd4Zk5Zc092RllYbVQvRWNCdHhyQkszWjhTUXhpTFNVMHZq?=
 =?utf-8?B?VUs5RlBOU2ZGc3pmVGdsdUhGV1VxUWJzRXdMNUVZQWlSZlp6d0tlR3BEc3pO?=
 =?utf-8?B?N0p1MWJqM0ZOV1NCRHdyR2YyRk1RNFJzQk9RUXJRYzd4TnhiVHRCVFJqWDg3?=
 =?utf-8?B?WnJJb0NpaS96OHQxZU1lb3V2Zmg4K3ZMUldZUnVDMTZhbnFPbTY2WVJZNHIz?=
 =?utf-8?B?TjlvdmVIYndRVzlZQlB6M2dGV3VKMHRLL0VmNXNHTFV0UjRpNmMxSVRsRjEr?=
 =?utf-8?B?bDYvckNjSzkvSlNHZjNrUVBHUTRjRlBxWHY3YVk3Z05EVEpwQWEyNVBVKzBL?=
 =?utf-8?B?eVpOZDFvaUZSTVVBaUxVaGl3SWI1N0JPVzg3eGFFQlVHdlRza2lKVTlpcVd0?=
 =?utf-8?B?USt1YXg5MHlvQ1dtcXBTbzdTaUl6c2JjWlIrdDdOQnEyd2pzbXQzT2s0bWI5?=
 =?utf-8?B?NHFuYVhnWXdnSkhJaGZ6RVhZN1lDQlZGNHRCaS9zdFU3Ri91RlVIbmQwaDl1?=
 =?utf-8?B?NHpZT2dIcWI2QjlxV3BpcVFwMEZGY1J4ZjEyMDlPNnN0Y1FnVTE2QTN3c09y?=
 =?utf-8?B?RVNXeUxIVmNmTHBjY0RTMFFoRnUrUURkSVhXUXB6RkFJRzF1SU5kUWxQYzRG?=
 =?utf-8?B?NHFoLzFWdEFzMER2dytyMG9JckwraHl4Q2t4anp4UG1FRVA2emtLUi9ZMXhn?=
 =?utf-8?B?WFZmWFd5Y0ZaZ25Nbnp5djBITGJUa3NPV1VSZ0wxSHUyYVdxYkxrdnhEVmFi?=
 =?utf-8?B?OE1TaTNCK2RydldhbVVlQWtyVVBveTYvVmxiWWd5ZVBneDZBMmFwR0NxNmZq?=
 =?utf-8?B?cVdsSEZnVWp2emh6cnZrYVNtcUZ0ZDllcWJLanpkbFYyTDJRTmRlazVhOEJn?=
 =?utf-8?B?RWJVNmNWWks2VDNrWm14dkI4Y0haeWNtV240Y1lMb1N5dVhZQmxGUm9VUFV6?=
 =?utf-8?B?TlRyZXdLUzZWaVJZdXpXMFlBWEh2SW8xc0VWTWdXZmxuYmxFcGM4ckd3WG5w?=
 =?utf-8?B?cUhpcVlRMW1HLzVGLytsL2JzNFliNVc5aXNtVnh5M0JrQkJRQXJ3VXppMzV0?=
 =?utf-8?B?cHk0cTlPZ1VYbytIR1BaSVlTRHVwMnkvY1JPam82a01vQnlOWkYzcDZoSEVr?=
 =?utf-8?B?aVg0a1haM1VpcFgyZDZsQ2NWZ0ZBbHJ1WGZORElHQy94cm9hZVpwWEFTeFRG?=
 =?utf-8?B?bi9mNkQrRGdtdk00MHVOZXJtLzBicmtxTjUzU0loSkhhaE02VUpzSUdlNzRU?=
 =?utf-8?B?bWlVcmM5WVR3MVNoakZLSEhhVEQxdDNxK0daeHQyWXV2NDU0bkhpTmhTVUNE?=
 =?utf-8?B?RFV3UzZyYnR2dm4rVWlROVZkS2lYc2Vaa096MUMycXBqQnF2ajhaZktJb3Nh?=
 =?utf-8?B?aGtJQnJYZW1XWGJET2dtWnNCU2tUdEU1d2gvUWJGQnorZTlPWW84UHRUNVM3?=
 =?utf-8?B?RHhYREswdDA2RWVNZ1g4UFltQkJPa1lQVUlXci9zL3ZQWTZPMEpJYlFQMmVT?=
 =?utf-8?B?bDVrRVI3cW95Tmc3K2VYeUlWREwycFZwd3lDYUY5VnhCS29mSlVkcVpVWlAy?=
 =?utf-8?B?dkUvdGJOU0cyeDFXKzlwZW40TlI0cjRxeEFqQ1JUODlqaW9SYzE2YXBFNFlG?=
 =?utf-8?B?Zkp6VnRlU3E0VW9hbUhnNG56b0x5QzY1TG9GQmtTN2VKTFROTk5iYWRPY0g0?=
 =?utf-8?B?VUxESjlRTHY5VU1Nd0xwUFpSQzRvZ2pHcDhMM09DYXZQWklRbTd4bDB0WUxC?=
 =?utf-8?B?ZWxxSTNwT3BKVjZ4QmE1aHRSNHdYK0g0MGJONHJ6c0F0VDRCNmswTVhzODd0?=
 =?utf-8?Q?8Xq/cGSQ1trsDduk=3D?=
X-Exchange-RoutingPolicyChecked: fhkaNcDyTonKcY6yk/QSSZQSjsL5UfFL4DJFvSbUiUVpZCPvv3gn3a6oCTv2LM6pDf7IMBTQQpllWYyFGJrClDe3qrRypv0wXLPr4dWFKzBQrq3rFVHvMmUQFHh3cCU9PrYvaAneec0EktVrPl3uAhmSIU7dg+J/h/U/FU82jyEQMRYwpaj9135af4/vUUKjoJc240p+mAGDS2cbeTS6floOT1q4Nqhhq/orqX3XS2q9yuYYS5x0bHVtldPGsMMcX4tEBwOug/A6OF9GuWA4/srS6Ogj8bIvlcWwaBXw+JjChSV3ZsF6+LK9PHf/AkkXWCrlZMwE+mFAfbUMdkLZLw==
X-MS-Exchange-CrossTenant-Network-Message-Id: a8cef9d7-615e-4a48-7704-08df50bdfcc6
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:48:23.3139 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: frJ2oQ0QNi+LwaJW/nsGZdNM+ZyYNabznpuNV11GrweQrUPn2iZjDp6b3jJfqKJxuihBalgeOdYpM1uxQvJniJG3wD0sbHtLMteyM9t33so=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR11MB072844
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



On 12/2/2026 5:36 AM, Matt Fleming wrote:
> On Thu, Nov 12, 2026 at 01:45:56PM -0500, Vincent Choiniere via B4 Relay wrote:
>> From: Vincent Choiniere <choiniere.vincent@hydroquebec.com>
>>
>> ice_tx_hang_reporter_dump() always reads tx_ring->tx_buf[0].skb,
>> regardless of next_to_clean. The Tx cleanup path frees the skb and
>> marks the buffer empty without clearing the skb pointer, so slot 0 can
>> hold a stale pointer. A NULL check alone does not cover this, and
>> devlink_fmsg_dump_skb() can fault on the freed skb.
>>
>> Using tx_buf[next_to_clean] alone does not fix the lifetime issues.
>> The dump runs from the service task without synchronization with Tx
>> cleanup or ring replacement:
>>
>> - ice_clean_tx_irq() can free the skb at next_to_clean while the
>>    report is being prepared. It calls napi_consume_skb() before
>>    marking the buffer empty.
>> - The ring saved by ice_tx_timeout() can be replaced or freed before
>>    the service task runs. ethtool -G replaces the ring contents and
>>    frees tx_buf and desc, while ethtool -L can free whole rings.
>>
>> Record the queue index, next_to_clean and next_to_use at timeout time.
>> Before reporting, take RTNL and check that the timeout was on the PF
>> VSI, that the VSI is up and that the timed-out queue still maps to the
>> saved ring. A freed ring can be reused for another queue, so a pointer
>> match alone is not enough. Copy the descriptors and IRQ name while the
>> ring storage is protected against replacement. If the check fails or
>> the copy cannot be made, report only the values recorded at timeout
>> time.
>>
>> As before this patch, a successful snapshot shows the ring when the
>> report is generated. A reset of the same queue after the timeout, for
>> example by ethtool -G or an MTU change, is not detected.
>>
>> Tx cleanup can still run while the ring state is copied, so do not
>> dereference the skb. Retain only its pointer value in the dump and
>> remove the skb contents.
>>
>> Release RTNL before calling devlink_health_report(), which takes the
>> devlink instance lock. Build the dump from the copied data and free
>> the descriptor copy after reporting.
>>
>> This leaves devlink_fmsg_dump_skb() without users; its removal is left
>> to a net-next follow-up.
>>
>> Observed on an E810 PF passed through to a KVM guest with Ubuntu
>> kernel 7.0.0-14 (PREEMPT_RT and a local scheduler patch): a delayed
>> queue IRQ led to a Tx timeout and a page fault in
>> devlink_fmsg_dump_skb():
>>
>>   BUG: unable to handle page fault for address: 0000000004cd0c11
>>   Workqueue: ice ice_service_task [ice]
>>   RIP: devlink_fmsg_dump_skb+0x2d8/0x5d0
>>   Call Trace:
>>    ice_tx_hang_reporter_dump+0x1ce/0x210 [ice]
>>    devlink_health_do_dump+0xcc/0x190
>>    devlink_health_report+0x1d7/0x260
>>    ice_report_tx_hang+0x7d/0xa0 [ice]
>>
>> Fixes: 2a82874a3b7b ("ice: add Tx hang devlink health reporter")
>> Link: https://lore.kernel.org/all/20260327072332.130320-1-aleksandr.loktionov@intel.com/
>> Cc: stable@vger.kernel.org
>> Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
>> Signed-off-by: Vincent Choiniere <choiniere.vincent@hydroquebec.com>
> 
> FYI we've been running this patch at Cloudflare for nearly 3 weeks and
> it seems to resolve the crashes we've been seeing during tx timeout.

It looks like this landed before we worked out the direct applying with 
netdev; it'll probably be the faster path. It looks like Przemek already 
reviewed it so if can Vincent re-send it to the list (I'm assuming this 
is the netdev preference), netdev can apply it.

It looks like Simon had some comments [1], but nothing blocking; maybe 
something to consider for a re-send.

The patch looks ok to me. Feel free to add
Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>

Thanks,
Tony

[1] https://lore.kernel.org/netdev/20261119112409.GU860048@horms.kernel.org/
> Tested-by: Matt Fleming <mfleming@cloudflare.com>

