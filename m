Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F414606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 22:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=I2GiGBtd;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CH1463Ip
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 679F2812BA;
	Fri, 11 Dec 2026 22:34:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kxnz7vzD5ZrV; Fri, 11 Dec 2026 22:34:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7F07D8146D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797028483;
	b=ZCj28i50s8GsgizYIwKzpC9EzanFYn+nDYZAzjsrRK2cdoPt2yUHOWP5Gd+a5uH9NdMC
	 TH/LU1SkV7ozrsM2HNX+ZyV8bq8OOxbMQmkJ+iMP2hvEaSbzR+FZqo9dvv1fORqOatEP/
	 ZxqLZSEk914MxBu3IPIbzV7RmluYeK4fAmvPiVVAALGNyeQyx+rWSCzDlU2UQnRmZ8swK
	 9ipWQw9KEOBFsEu+5PKL0ZSP/lHnT/48zbNjYkvkckHu7fvf58XAFf/SSD8rw3FvFpNW7
	 aalblvJXwsIX8a6+fYe61BjaOoWbh748fnBAeqisKBGkRZKuYzr3kh9smNWxH4xd/bQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797028483;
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
	bh=6rwL+zv/U5OPpVMugkR630xrYog8Ukiauq4VHcDYQgk=;
	b=AYriXC0odQglS8CppNzK47XklMMF5X9L1TlXeOMg4HgJ+eYh0K3s0fb10FNhkYnpgjGc
	 GFK7+HDRDDdBhL/h6hHDtOxvbdKIt+30+sNX2jOAlY7D+EWWWnUCxN3fhGIYoPCrlVIDT
	 757Xtp15o8OJqmChQGjyVH5Np1NJvHFU/2o20Rb2oaLe4mFUeX5GZS1PQsNQboTmbgvgH
	 1mzfiDdD6I2Mv5FraVfagATGVzYsQQ3n781TJuQupxuqXo4DRhfhJt+aFDClOZcQbl2ZY
	 qShDTEKoPH1Yp+t+cQXSC1M3BBSUYjli+clihK58z3IFMx8mZXfJNJ1hJ2yQ6C44t8Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CH1463Ip;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797028483;
	bh=6rwL+zv/U5OPpVMugkR630xrYog8Ukiauq4VHcDYQgk=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=I2GiGBtdeIDXUCiwYV7efmHBQkLo98E7pru4hUHseyA1CVW1OKJUKjdxwEj9zD/SO
	 gCj8NtG7GdWiVn9loPV/9JRPe7Qt/a5lEv4ITG4+rUSDSeg8DXbT2l9ZT7y5LhZfRy
	 RERSDEe0pENLINcNxKWGlh2zZXBycN0FQGkW4Q9udeyTExNZ2pDuNtyD3OIxriqQx+
	 JvcSoeiFd6fICOdZWKgDv8IoO8KjWvLTEVqOi2oskXj4P+7zLUre5GvsL6PuB/ADGu
	 4+Eezkc58M34XlaF+4Pa2f3hp7B6bymeTW+r52U6f/5OX1U+rJSBIUCRCk3s5XeLcD
	 adr2ib97jlJbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7F07D8146D;
	Fri, 11 Dec 2026 22:34:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 60DF2111
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:34:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 46AA98146D
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:34:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FP6O0aLqn0ha for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 22:34:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 03177812BA
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=CH1463Ip
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 03177812BA
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797028480; x=1828564480;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=6rwL+zv/U5OPpVMugkR630xrYog8Ukiauq4VHcDYQgk=;
 b=CH1463IpOYI6MqE7meOymTgGxBROx2hWVMtSix3c/muaQuRd0H5fuq3H
 HNGTgViNB2cVTHSJrF3duL7G2pHfTRiwjCEDJWUx5Jz0o4arqUtPq44ih
 yMrnBoNAwHW7HRY2emki+lo0knRYk7qjlBfyx8WhpEwNV5mh27PcVKbRQ
 EhmtypnQulCflVpFJpDU5cCFxMiiBE4SA90lJ3iUJ5saw/I3TV+NA61oi
 PPWE/LnEzf1+K8ScOr/TNyC9x+SLSw5fwNRtOqsYQSwIATCF9Pp6vLnGs
 CRcZHaBI+mZo6tI7/Jq5pKOw4qMlF0+5jsyFepB03qpz0GRdoooWa7C5K g==;
X-CSE-ConnectionGUID: J+JvshQTRhuU+D0NEKihxQ==
X-CSE-MsgGUID: wS8YcBCVTHGOapbGBkmWMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5976586"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5976586"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:34:39 -0800
X-CSE-ConnectionGUID: NtpUbPspTtylU0rUV0nTGw==
X-CSE-MsgGUID: qXPIwMrcQf2Wq5NuRxckNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15990323"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:34:39 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:34:38 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 14:34:38 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.15) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:34:37 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:34:35 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 22:34:34 +0000
Message-ID: <d0c32c93-d745-4efd-ad71-75a0b52cd775@intel.com>
Date: Fri, 11 Dec 2026 14:34:31 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] e1000: always cancel the reset task in
 e1000_remove()
To: Joseph Telaak <joseph@telaak.dev>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Stanislav
 Fomichev" <sdf@fomichev.me>, Joe Damato <joe@dama.to>, Jacob Keller
 <jacob.e.keller@intel.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>
References: <20261203-e1000-remove-reset-task-v1-1-71d6e9464dc5@telaak.dev>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <20261203-e1000-remove-reset-task-v1-1-71d6e9464dc5@telaak.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR02CA0025.namprd02.prod.outlook.com
 (2603:10b6:303:16d::11) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|CO1PR11MB4979:EE_
X-MS-Office365-Filtering-Correlation-Id: 08cd4379-98b0-46cd-0ace-08df57d6ee7b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|376014|23010399003|1800799024|366016|261022105027099003|261026140227099003|10067099003|921020|261021123027099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261026121527099003|261021121427099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: cd4yf7Cn5YmJ0vjWJlX+pn8/bwM6XVcS61eWD0FXMF9IIPwbgVca1FH/BfWrwb0102ClSNJIfNV9bgVmDMOaR0lfd4mRMnfsDEd00+lAE/9UkUf65TaZfynz0t5nTfZMEypgC2jgQVY74CeO1YvcNrBQc5SFBp1+9hyC1blZT/gEjze6LMOyF0nC6c1m/MunQdXgvospusMBf3zYiWurbN0wAxB+z0IlpV1h4WqivDG6zzWtkr5Tv41jfysqW3QQejGIRwXu5EVKRbWJc7RckiGSs6AN/5kgLEDZqLpNrNzG6EBDUl1umv5H+gh+evPoTx6MH+mpo51YMgWOu4DOMA84ut9+oKU1mNSicB0uLLOH2briKRieGofaXr/iGN1u+aVKEUAc0bWn5s4RzoYcNkGy5/WTxa4OPXWWpG5Y4cvGv0g9UZPrLiWr0jA9LQkkKSMUY5tpPuj4/vvyhS/x+IlOLvFwF1Sc2jeH8SUhObGdxxWtrVyCS4ho1Iu+BoRzMwyEPnyhIDZAPeaXVxYsz8TAAFzuNL037qZT2fAw+c8iIiafFLKIVsO3BKg+6IWVyMkliCFkWv2Ejna+jImflLAp62kt5Y44GBvcyEyJyBBbTKRbuBHAsbOWgWRWEcPeANmRw3jY36HHylNTcynk4GwNnC/Gb3fi1nY2EWDbylI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(7416014)(376014)(23010399003)(1800799024)(366016)(261022105027099003)(261026140227099003)(10067099003)(921020)(261021123027099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261026121527099003)(261021121427099003)(22082099003)(18002099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M3lFUmhTMnoycXBWMXpuMTVjcFpZT1ZZVjJvVmlWM2cwcGs5RmZBWjhYanBq?=
 =?utf-8?B?NlNsdHNSbkxuVm93V3VJM2RjbHEwN1JEZWFqcXpGSENnWFhvbEpxYUlmS0tJ?=
 =?utf-8?B?VFNwQTJQOTdzc2hON0RzQ3JEVkovMmttQ3R1OUFrQkRaNHBBQ0tRKzFJZk1t?=
 =?utf-8?B?NlQ5bmlRZUlCcCsxejlrR0RtdHRxNFhrYTJOeWVnczlrUHhHU1FBN3c3RFVX?=
 =?utf-8?B?WXN3SFlTR1pVOFBhV1RqM2t4SW43RmlRTDVPZTJJNG1reWRhaFNyWnRzMmFQ?=
 =?utf-8?B?UUdFa1dUQ09RUjNkRnZIVWJpVVo0d0kvZ3pXdHhvY3MvcTJqZWppYTZoejRT?=
 =?utf-8?B?dHpEZ2wxb1NZb20yejdYTm1MMk9IN2lTQmlwd3Z2UU5OTUVpZzVJNTN5STNh?=
 =?utf-8?B?cy85NGpIRkZMOFpKS1pzdHRTaW1vQkVnTEZsdHlOMHEwMXpFNVRpc2dZZGtZ?=
 =?utf-8?B?cWRhaE5TZE9yRTFucnNCT2FHLzB4Z2lHVjhWdUIyZHBIUFBaU2NPOTJwNnJp?=
 =?utf-8?B?M216MjVmYkozREZhdnEzUjBUOEtZaDA2eWluSmtRSFR0ajBrZFlUK05nUE45?=
 =?utf-8?B?SEpYZlN5Qk4rcEF3ZWxmTkFJVEdvNXZpTVZpZERxY1NzT2thVkJvK2JuQ2RY?=
 =?utf-8?B?QjdvOXVzeXNSaG9XQTBPY3lpRXovV3Z4d1EzenBYdzc4emVwYmhLV2RZa1hV?=
 =?utf-8?B?a09YSTNzVWtaS0RNSzcxTHZIMWtVc2Jlc3k3ZG94ckV4OCttdmgrY0F6SFFO?=
 =?utf-8?B?SVk3cmtGWXoxU1h3dVdrb2lKRFdrcWwzL3h3elJrQy92OEh4SGQzcktkRTVr?=
 =?utf-8?B?c29PbmRhbVAzRk1zeWNXcjdYZEVWVXhCd2YzcW1JbFdaN2lOV3UxNDkwdHh0?=
 =?utf-8?B?cUpnbzMwbmxtYnVablB3UDg1VFNIYXVPcVdWaXc4SUxTRzA4ODBGVldsYkVZ?=
 =?utf-8?B?UXY3WUYxb3h1eFVrS21mT1VLci85OXhTTXpFV2dYMzdURkNrQ3YzYUVCSldG?=
 =?utf-8?B?MGd2VkYwanVCalRET0kwWU53U3JwTjE5RFVkOWF4U2lGZFBlNnFaUllxVHl3?=
 =?utf-8?B?M0s1ajQ4UEt6Y2IyL3krUEZ1dHYyaEQyNFJ1MHNQamE0RERENW9QZ3J0c013?=
 =?utf-8?B?blFvVEp6emVBR3hWVWNVWVFsNmxVZUUxT1hvV1Y4NDE2SFB0bkthaEJjWlhY?=
 =?utf-8?B?VGZWY3ZMajNmL2NjdWdkNXlxV09Zdmk5RUxwbnNXa2c5OGZxWGliTzVyRXky?=
 =?utf-8?B?U0F0d283c2o1WkZLd1pad2xwZUJZWmsvakU1T1k3WWJWKzhtcys1MWxCM3Jt?=
 =?utf-8?B?Y2F1bXM1cU4ydzY5d2taa2hlbWhvTHcwZENEWFlKZldjNk91akQxRFRRYkJx?=
 =?utf-8?B?SUtrdEMveG5kTmF2UzlEdkFmMTRwaVZkMXZIMHRFNWFVRjFWVEd3bVh0UG1u?=
 =?utf-8?B?NmxLdlRQdzluUmZtWU5RclVWc3ZzblAxeC9ESEZ3QVV2K0F5TXNESDhVUlVU?=
 =?utf-8?B?cnNkV0piNFZ6Mk5MMEwyWXcvQytWSVRJWE9LRVdZeW4wdzlaNFB0M2hwc2hE?=
 =?utf-8?B?OGhkM0ZnYUFGY3RMMVUxVVBWNTNWYXAzclNZclFtMEpDSTUyTlVIeitwbGMy?=
 =?utf-8?B?SU4xeGMzOE1yR3V2aVZzUkU3N0ZORE9BSUJiNCs5Vk5HbGErUTYxRWJ3MklK?=
 =?utf-8?B?MDYyV3pCU1R5M2xBL1duL2ZMOFpPMHpFZDdERVBIUkhEajN1aG1RSDJsOGh2?=
 =?utf-8?B?a3J5VExKVUdrUFBhbFQ5WTROMldVV1JublFwcHY4eUxjUUdlTVFMR3Azc2dy?=
 =?utf-8?B?alFheDl4Mk5hS3pBTkNodmNsOFVjQVFXMkNRUDJLVEZrME9ZT0xUbHdjeU8v?=
 =?utf-8?B?SlJMaUtwVnh2WjkwZjk1OG1pckVrT0JlNUxrKzFoZzE1empNT2FkVHgwVjBG?=
 =?utf-8?B?NEp3QUVPSzRkR25EbUlBNjZlN3p2Z2ZFVmU1djUxL1JmYWFNSUFMR1NncFZr?=
 =?utf-8?B?aFMya29SaXNFMDdUb0piUXVpbkVNLzhTWVRCZk5aejRia3dpVW1jaElnZVFF?=
 =?utf-8?B?OW1RNERLNURDYTdEZDc1WmVNY2Qyai9iOTBqdXhsdVFWYTNpNS9ycmdLRlZh?=
 =?utf-8?B?dS9ZSDgrbVBLRExPN3N1enNiYWxNQ2cweFBXUXpRL0NoZnRYMGlHS2ZEL0lj?=
 =?utf-8?B?eFNOVWx2Z1RucGkwT1FCUEJFeUdMb25kTHhDMll0dGwrSzYvK0xBL0twem5x?=
 =?utf-8?B?aUMzUy91TVllQldaaVo3cktWRHF3a2hRTW1GTExhYllNNitzV05lRWlBRDAw?=
 =?utf-8?B?dFZEakxSNThnUThDbWFsSTQ1dEZNNW51UDlKZVhycktqa2owby9Ndz09?=
X-Exchange-RoutingPolicyChecked: ZsRUZBkpoUfb0+iTxxdKITVRu4Ri3sI4Wv+IvkRY1IItQx31IlmtLhhQyJWuKAdEMFqUrIAtc2fu1AHtJxuSCjIvo+Hx3xpPVX4hVpzXE0kqOZfZ8DQskF4FbAUvqEHnZZEseQK3zl9FD7X6xOREsKXStT1s5vxTrwidxEJiCFLdQXhVHHxnt7qLQ7qz42CAYFVDrrQT25c3JSom2Ux4MhUebTIvhvS32UFeotbNjcxLlUR8vg/cNQrmWE9OkVaY+zlEYKiS97TmMeBq774Af4DKJMAjraoPG+Cp9eE7XuTCc+ujuFCrdhawk9Vwl3G7pgV6x2Ko0K+QRn1F1oRGgQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 08cd4379-98b0-46cd-0ace-08df57d6ee7b
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:34:34.7114 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: anvytC4NTdFP/aUKQ/bdvwalzirEGDmUXtTg7xFu0xiOPe4ksqDRZG4j8jAJfSpu3St9KhUci5fp2ZhQcTivyHkA44GcGo4DW+vO5tdaPYU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4979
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/2/2026 10:14 PM, Joseph Telaak wrote:
> e1000_remove() skips cancel_work_sync() on the reset task while
> __E1000_RESETTING is set. The check was needed when the cancel was in
> e1000_down_and_stop(), which the reset task reaches through
> e1000_down(), and it stayed when commit b4a8085ceefb ("e1000: Move
> cancel_work_sync to avoid deadlock") moved the cancel after
> unregister_netdev() in e1000_remove().
> 
> Every other path that sets __E1000_RESETTING runs under RTNL on the
> registered netdev, so after unregister_netdev() only the reset task can
> hold it. The check therefore skips the cancel while the task holds the
> bit, and free_netdev() can free the adapter before the task clears it.
> With __E1000_DOWN already set the task holds the bit only briefly, so
> this needs the task to be preempted there.
> 
> e1000_remove() does not hold RTNL there, so cancelling the task, which
> takes RTNL, cannot deadlock. e1000e also cancels its reset task
> unconditionally in its remove path.
> 
> Fixes: b4a8085ceefb ("e1000: Move cancel_work_sync to avoid deadlock")
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>

Acked-by: Tony Nguyen <anthony.l.nguyen@intel.com>

> ---
> Sashiko pointed this out while reviewing an unrelated e1000 series:
> https://lore.kernel.org/r/sashiko-outbox-245054@kernel.org
> I know of no field reports, and I could only hit the window with the
> test hooks below.
> 
> Tested on a CE5300 board with KASAN and lockdep, using test-only hooks
> that queue the reset task in e1000_remove() and hold __E1000_RESETTING
> in it for a second. Without this patch KASAN reports a slab
> use-after-free in e1000_reinit_locked() from the reset task, with the
> netdev freed by e1000_remove(). With it, e1000_remove() waits for the
> task, and unbind and rebind work with no reports.
> ---
>   drivers/net/ethernet/intel/e1000/e1000_main.c | 4 +---
>   1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/drivers/net/ethernet/intel/e1000/e1000_main.c b/drivers/net/ethernet/intel/e1000/e1000_main.c
> index a52fff0259a1..d79e7ca69792 100644
> --- a/drivers/net/ethernet/intel/e1000/e1000_main.c
> +++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
> @@ -1270,9 +1270,7 @@ static void e1000_remove(struct pci_dev *pdev)
>   
>   	unregister_netdev(netdev);
>   
> -	/* Only kill reset task if adapter is not resetting */
> -	if (!test_bit(__E1000_RESETTING, &adapter->flags))
> -		cancel_work_sync(&adapter->reset_task);
> +	cancel_work_sync(&adapter->reset_task);
>   
>   	e1000_phy_hw_reset(hw);
>   
> 
> ---
> base-commit: 68be40d53028e490d37ff7e754dac4afae2ef421
> change-id: 20261202-e1000-remove-reset-task-f2c8d8518822
> 
> Best regards,
> --
> Joseph Telaak <joseph@telaak.dev>

