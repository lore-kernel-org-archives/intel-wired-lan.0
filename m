Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D38606A329
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 14:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=AX2621MC;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mdsThxoF
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7994080C6A;
	Mon, 14 Dec 2026 14:57:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J73NvytnBafC; Mon, 14 Dec 2026 14:57:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DF2E880C93
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797260243;
	b=hNEz8Qh/k9MEkDySF8IbN0FXfh23w+wVrKnVZaOm4rLmtFaG8bDVZL2/ylB3AhUVM9dK
	 Wh4q8l0o0xuriiw7k2NRdDvPfSgJfLwT0rO5KD8tFjQ3Je9jCuPPRatJAkA1qjacRrIbF
	 FMk0LHtNlWe6RZaNwuqpl9R6VnrSwf1ivhQkF0sMv6WuxOyDqscLYeUuYStW0N2ioeKa0
	 760Xfna3RdcgM6cYmQ/+CNJY3w+kNLTO3IMchuKRhl2Jz9RX/H/xIGqm3INIx6TgBQoTc
	 yftxeSbE8hSrQcX2w7sFuJTmEph87Cez9rh0s10K7a/eOfnoCPP3MEH9AqUv4cPp9GQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797260243;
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
	bh=N3Fxbur+xZ4tGdheGMtz4D94H+aKxQBEfHXv17gXo4I=;
	b=juuEEUCAZ10ASI9uE55CMKjL9jTczJNO0VGgN2MYkEDddrDVzGQfr4sU5cYsmbLMiR76
	 /wC4jA/eO4lkpsUMOL8NzlHdflM8X/NoZ9AChJhEqN6qTXdQQrnN3co2vfW9baM9iKsVF
	 q6XOZS7dygxd8Ux8uPlbw/mjxI8j18B6fVf0g27bIanYozh25kqBq9jY3G/LHcfCEmc4X
	 +0zl5WFiL9Ph8/hG5Oaw5Gg1rDPnQykHPdC6Ldqny5RTeIca99OJEvtYjAPymfYiWEz94
	 2BY5Jg6q0xhyQRJnhb3c5hp1QtsUDwPV5JtYvN3VL3X5+uhFcUqRSIzFYWlAmcrJjVQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mdsThxoF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797260242;
	bh=N3Fxbur+xZ4tGdheGMtz4D94H+aKxQBEfHXv17gXo4I=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AX2621MCqcJGOwLX0L+eZnS4FmLifqPq53nxBy8k2pDpkzpYaIFhzDA+5QAjBsMfJ
	 5hLUND7rncO4gn4W13oKCX7PwJ9Xg4K/1uOFX4zsi3WFoRgrVqQWmYim0H0uOVFyvE
	 OPitrgRK//5FBEteBOtSZnwa1hI7M2v9sp5p1CdVY4MYfTcSd2RTJ7gqDV04rD4M0x
	 vq59a0g8DzMWx0etGwmDvl9VbmtDLdCCG7ki6+iWSS4mEB+kPjCV9/rPSrJeDSuUJ3
	 NseqLAlVBOZYyenBswmUxpU730ggtCtHFve7cIxflTelB5zWRxGXKWjsHgkPEYuvVg
	 lImLj8oK6dCBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DF2E880C93;
	Mon, 14 Dec 2026 14:57:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 50556D3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:57:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 30F8E80CD4
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:57:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LFbpjOjkzf6T for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 14:57:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4734F80C6A
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=198.175.65.18
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.18;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=mdsThxoF
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4734F80C6A
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797260240; x=1828796240;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=N3Fxbur+xZ4tGdheGMtz4D94H+aKxQBEfHXv17gXo4I=;
 b=mdsThxoFaevQ2h77h6BzZaa9pxezK/pq+gx1pc/8+SlPE3oQ1bRQLdv4
 +etLyXS73m/SOJ6ypw9sTM1C2knSH+GIhaNw3IzRBgWDaSOmV1Zmc3w0Y
 9oeoVIZzXP3rF/hKdUJGltrhvSXC1XotOzEeA17nMOQv9GZ/LIWlJjcpp
 TsQguNWGe1Ksdw0yPw1VOVOWtpt8CVnqI8PZfCnZBA7Z01/Mb3nwxXFs/
 5UQVGX5/4Lq/pwAgOLUarCRSmY5cDPsfiu8hxxLHojd6ee5zxDNjZ3934
 39V3yPvpoYMwFc29zNGiypKVcqLsUEM56JZJCDCNJZGMWddO/P9DR4Lne A==;
X-CSE-ConnectionGUID: QJr/G7QMRqiK+Q9uPb24VQ==
X-CSE-MsgGUID: o4EJRkU1QVis+WoKtLkM9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6307521"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6307521"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:57:19 -0800
X-CSE-ConnectionGUID: E3WAp7cJQ6SmhdlqIMaW7A==
X-CSE-MsgGUID: rglt74nURRCgnfna31i4vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16568161"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:57:19 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:57:18 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 06:57:18 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.23) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:57:18 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by CH9PR11MB9928.namprd11.prod.outlook.com (2603:10b6:610:342::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:57:15 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 14:57:15 +0000
Message-ID: <f33fc080-712e-4f1c-8838-84935ce35d77@intel.com>
Date: Mon, 14 Dec 2026 15:53:00 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] ice: fix HSYMM register out-of-bounds in symmetric
 RSS XOR
To: Petr Oros <poros@redhat.com>
CC: <netdev@vger.kernel.org>, <stable@vger.kernel.org>, Junfeng Guo
 <junfeng.guo@intel.com>, Simon Horman <horms@kernel.org>, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, Clark Williams
 <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, Dave Ertman
 <david.m.ertman@intel.com>, Mateusz Palczewski
 <mateusz.palczewski@intel.com>, Leon Romanovsky <leon@kernel.org>, "Rafal
 Rogalski" <rafalx.rogalski@intel.com>, Shiraz Saleem
 <shiraz.saleem@intel.com>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, <intel-wired-lan@lists.osuosl.org>
References: <20261214145324.2823469-1-poros@redhat.com>
From: Alexander Lobakin <aleksander.lobakin@intel.com>
Content-Language: en-US
In-Reply-To: <20261214145324.2823469-1-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0006.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::16) To DS0PR11MB8718.namprd11.prod.outlook.com
 (2603:10b6:8:1b9::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|CH9PR11MB9928:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b0a01c2-5f35-48d2-1b9d-08df59f28a62
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|7416014|376014|11063799006|56012099006|5023799004|6133799003|3023799007|18002099003|22082099003|261022075727099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: HBB6mktLXPqQpL7PXq83VxARboQpfMhXTQSyjou34RFu5r3GuDM9bp8JIatZi6rJecGI5UHHjCTG43vM/CdAHOUsRfTfnHP7yWSf9p5DLEj8aSPY7BPjyYA6+/7D/C9UeJeMuIR8nncZ3hbXodCSUKLdQXUQoEosN8xImX7oNPWH9Mn3x0/nEfLfX0clGK3cMYfE+dkU0/Ovxczmf98V54/qjxwBbGIS7oiyUyMQxCspEt5UKCNNb6YSBxJIHyBp7Z90IZNUBlcQTkvMfZwE8e/VerPnQSW0G5As/N5DDOJVyfAm7JfekaX9sc7d9pJC5h5WwLH8qoV8iFbdzu7AaDs7u3gY01aVYiwt5vVjy6w+oKDD3IYC8E8fow5pKXUEtYaTmbSNvtNImLj0B8hdlkPXT9LjIGGTNRMaTOS0ukklXoBcptSEKQhTwN6lhDb96ihoUg/dbSHBe1j92B/ZyJ6+fIX9s4E6NSZqNj6CWgxx1hn7Su+twmswSf5hbHvXvwWlFMMmb92rYwOTaIVOdv+6P8F0bsDsKnpOpRzTSMi3J0gao6j//sueBMbi6d3y3gCP9ERQ1onQBv7eRcF/i2hB9NFYVzjaVGkjZglNLBfyjAiGLnsVIIxUyPjUIP6EMVR26eJ8HUvXCF0dFyXlserqFwZKqLrauElKVNLYznY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8718.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(11063799006)(56012099006)(5023799004)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c2Nsd3J2d2kxbmEwZDUxcHFrOHBPWVIzbmZOcmdZKzcvZDFpNmJKU0hSRzZr?=
 =?utf-8?B?QkdvaFlaeXJWZHJ6dVRtR0JpK0FINWtsd0duNnVqODJwbGlKWUVZOGh5R0dP?=
 =?utf-8?B?RUdwa0ZNNk1xQks5SnBVTGVCMEhLT0dhblpZd3ArbDBLR1VydHYrU1VVSFRJ?=
 =?utf-8?B?WTNIZTNIV1JDQXhmbjRtUVBnNE10aW9sS1RHUTBQSGhENzlBd3B3OVFKa3d6?=
 =?utf-8?B?dEpYVHBqVmlOQXhZNU9rWVc2cUI2V0IyM011aGJHMkFMeEhvRE5PTk90N1VW?=
 =?utf-8?B?QlM0WHA2VmZWenZ0dXpBME5QWndaSklJNzRER2ZkWFJ4Z2pGblFJb1RGdFJ4?=
 =?utf-8?B?MU9iOHlndytOYms2R0MrZmt0QTNRUVFLVnZnRFBZSmM0d1RHY3h6S3JYdHA2?=
 =?utf-8?B?d095b3N4RXJZUlNqeFdLWHNZcUJZN09wYUFGQ0hldjdJR1VvNWJ3cFJ4Tjlo?=
 =?utf-8?B?ZmVhQVF0Slc3eVE5MWFvSFlMa0liUlkyd042Y3JFb282OW9RT0JaOWpHVVRR?=
 =?utf-8?B?cEQxa3BIaGkrOHdKVmRBQTMrVk55OU94Mm1Ib3R3Ukwxc2JjVEYwWmFRL1gr?=
 =?utf-8?B?SGFuN0o0TXFOL0VwcE14T2VWdGF4T3ZERnZiakJhcFFqOXRDR3ExeVYxWSt5?=
 =?utf-8?B?UC82R1g3RjhkbU15SW0zM29teStWZ1RZRWtUcjNva3hjV0wzNTFNM1hPWGg2?=
 =?utf-8?B?elBPbk1YdmlXOG9xY253bFBrZmpLYmttR3BTTHJvNXJWMi9NMGFKK3VGK0Ro?=
 =?utf-8?B?Q3hjb2FydjJFN2x2TXg5dytnMHM0UWZnMjgvbkVBaHUzVmJxOW1NdGUvd0JZ?=
 =?utf-8?B?R1d5aWVJZlNPZVM0N29HVUNNcUg4S3FwMUtUS2JKeE5MQnFQcG03c0hKb1Zh?=
 =?utf-8?B?OVJNWXkwWUV2cm5xYTZ2b2NYQXhLTEpwSHNjY0dUcUlQZERMK0lucFVmYzZn?=
 =?utf-8?B?VVpnSEVlS2E3LzJIQVlGMFJqNnVlUlBTa3AwU1RyYlNpUDIrOGxiZEJxUnU3?=
 =?utf-8?B?YlIwZXR1WjhVMFZJQVpHWkluNHEzZ3V0bW5HK3hoSW5zTCtnUmFtRlFyQkN5?=
 =?utf-8?B?UzNaOUIxSUFWRndONnRYeTllcjRaZ24vNUhlNmk5K0R6dTZVbGhSc2dVL0Uy?=
 =?utf-8?B?NHJXWDl0M0JyU1Fhc2dJK3AyaDlDZEEvOW9YWnBHODhPRUlPbnNaZ1MxRWZ4?=
 =?utf-8?B?TE56SFZ6ZVF5Z0hUemY1UWM2NGg5ZHYxRmhwNHNSU1pVMmFSaU80NVZDWFBr?=
 =?utf-8?B?cnhkVTEvMkdrN1hDRW4vODRPdHVaQ3JBMkRLaXAzd0g1d3lUQjR0UGZWbmxa?=
 =?utf-8?B?aUJuYy9tWWQwbENtYlJhMENaUUZUM05LQTNoVHRwbzNSMTYxWkRReDRwQzlU?=
 =?utf-8?B?OHpydUl1TnhWVUZTbk9kVVN3bE9BZC91OWNMM3JndXNjbmNqWGlqaXprenZV?=
 =?utf-8?B?ODMwRmpGcHc0S2xkOGpLdE0zK0lmWmQrOHpjdVBwenRmQUpGOFBkK2NRQzAv?=
 =?utf-8?B?V2FJalAwcmxsN3BiLzljcUJWQ0VCQWFhRlZOZDA2M0Q2TExSeWJlOXpEVnFD?=
 =?utf-8?B?bG5IcUN4d1dDekRNVzdLMWdib2hIZ293ZVFmbnpTQnFtbXJrMzUrNm9CQmtH?=
 =?utf-8?B?K0l6bC82Z3BwVUYrSUl3anpzdCtUMEtDVW90WE15bk4yR3lQVmVFWTAxajIx?=
 =?utf-8?B?RTBOZmtITFRZYTRsTCs3ZWxJM2syS21Ea3l1TjZTM0JNTXFXSzJxM0hadkJs?=
 =?utf-8?B?aHRVWGdsaXNHWWZlTFc1aU83dHpKcUl1d2ZkTnBmWWQzRFFzb2xQelhYS0Jv?=
 =?utf-8?B?dEd1a1FXc3NjZzl6bVRLaC8yQjZsajhsVy9WODZ6TVBEa2pJckNUanl6L29O?=
 =?utf-8?B?b1diSWJFSkpSdk5wWXR6SHJMVDVOSnY2UXpwc0RYa285ajQ3M21reTFzM2E1?=
 =?utf-8?B?QWxWVTZFUTZKb2JwSnhOWkx5VmRMNjM1TGRwUER2bk1sdDJsNzBXUnQ5ZDJa?=
 =?utf-8?B?ZDNkT1F4Skx4NUdvaVd0aWduZWNKbVJxdGkrSHhOVzd6VnBnRXBGWW56dTFh?=
 =?utf-8?B?WVQwaXVDYUtEelNOOXRhRFNqWTVFeDVwbkJBSWNjWWRERzEvazk2cHQ0VDFl?=
 =?utf-8?B?L2UvOEFzdmhpZWZxdmxwbmNCQXFFODJST3pEYWZtNlFzcWwxdFR3R2xaclQ4?=
 =?utf-8?B?bG5FTjM1NVlTYjlGRHVNSTF4M1J0NE9ranMwdGZRTVlzTnF2TUdvWVpsRXhr?=
 =?utf-8?B?N1RsSndnMW44U0RYczNRN1VxVGFXM01qTFRMNTFnbWsrOWhIUTNPazBzS2pF?=
 =?utf-8?B?ck5hRVVhaitkMGR2L0psckMxaHdqY0kvd1BMNDBkNkQ3TmwzVGxJSzdoemhu?=
 =?utf-8?Q?2D8xkhCUGtkckGk4=3D?=
X-Exchange-RoutingPolicyChecked: Luj34bwsm4oXHoeO6jQvGTOdF5H0KlQAcEJKs6JWo3i+YW2J4ylaaQXf/oBztUqjDVX7/PBHHs+JLom8C1XcA/0Kx6FwggRUVIxNDvivv/sqFx4HMAFISlg3+D5MzxvyN5qQnmQdcLGkq0lszB61YA2zZ1E4RSoqIPKQKXjQBJ4Fw611XYzxD7F5636cJ0x25z92x1TWGAq8PpDFhbkdNH/DrkQMWrZyFbOVfneu+3F/1gHY//umpL3bmNPBKYiR2iRMVvuPIDG6MuxXJgcEbc+8ZIZqV9ds4QwBY2v6fb9fAD2Kq5B4CTKVfYs+4m979KMZLUHvBzmvG7kcoSM4tg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b0a01c2-5f35-48d2-1b9d-08df59f28a62
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:57:15.1589 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GeGw12mrw/T4THznvj7/AzDcNwB6vU9PH2mB4IEvHfeiIRaPKK+49+2WShtCcCuH4luTwOykKndzt46oPzEH98AKbmahutwIUJWfiGfzeJc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR11MB9928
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Oros <poros@redhat.com>
Date: Mon, 14 Dec 2026 15:53:22 +0100

> ice_rss_config_xor() computes fv_last_word - (src + i) and passes the
> result to ice_rss_config_xor_word() as a u8.  When src + i or dst + i
> exceeds fv_last_word (23) the subtraction wraps to a large u8.
> ice_rss_config_xor_word() derives reg_idx = word / 4 from it, so the
> wrapped value sends the HSYMM read-modify-write to a register outside
> the profile's six-register block.
> 
> ice_rss_cfg_raw_symm() finds a protocol pair at field vector indices
> (i, i + len) and checks only that the pair starts inside the parser
> profile (i + len < fv_num, fv_num is at most 24), passing the full
> protocol field size as len.  A raw RSS pattern from a VF controls
> which words of the parsed profile carry the pair, so a guest can
> place it right at the end of the vector and drive the wrap.  On E810
> with the COMMS DDP package, a pattern that puts the inner IPv4
> address pair of an IPIP frame at indices 21 and 23 makes the PF
> program SYMM ENA with FV_SYMM_INDX 31, past the 24-word field
> vector, into GLQF_HSYMM(prof, 0) and send the mirrored write to
> register index 63, an address outside the register block.  The
> corrupted configuration is global to the port and survives a PF
> reset, only a global reset clears it.
> 
> Skip a field pair whose words do not fit the field vector, and bound
> the register index in ice_rss_config_xor_word() as defense in depth.
> 
> Found by an AI-assisted review of the ice symmetric RSS path, verified on
> E810 hardware through the complete VF virtchnl chain.
> 
> Fixes: 12ed3e5a03a8 ("ice: add flow parsing for GTP and new protocol field support")

Cc: stable here with # 6.19+?

> Signed-off-by: Petr Oros <poros@redhat.com>

Thanks,
Olek
