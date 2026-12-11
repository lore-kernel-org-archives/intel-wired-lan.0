Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838CD606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 22:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Ns1lc843;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bDJ6ZzGL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 60DA140B94;
	Fri, 11 Dec 2026 22:53:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 43I_sEc4FPDJ; Fri, 11 Dec 2026 22:53:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 63A7B406DF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797029601;
	b=hG9lS3kH8z+nvda7OUllELAONuO/fJx4iUKLLyNeNRy3Cj5AslQsuQV9GaKlFQ8snj7v
	 VCxcjEAWqIdwgpjiAd3UldLmY0eSZnl4K5hNSUFRiSUCNiMOBNpw8mUOxJxkCuDOxYt1w
	 jbmCV/1KHOKL4DJUUqU4tm6rQ4rhXw08lsyesSRMpkZ+h/5dmWVCGY02fLioHFdFdpUhE
	 NYR7g6GqLNE9CDNwtFsNYXileFolWhc9mRA+bVmhifICgUpVjLGIotMT5b+NiFAB763La
	 e31uaG6fIXtx9BBIcajpBYxHa6+vMDZ+sFvH6cE5Ezg6O5DTmxihhdcGevP1A5E0LFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797029601;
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
	bh=CiCWfaaKsaGyf0BT1AXqLOBSjyzfIpKAIrUTI6Q+k9I=;
	b=hRwuk9zXNMDSzDVxMlPo6SVS5QoPUersUtf4BgkBshjwwB88lRqbvP6cOBO4sd4l39jD
	 Vc72ZXkfryAA89X5xI2AKxHVZOBT3+RniRzc46yD6hGoOeU1dHb4yGz5a50iuok6XulEz
	 X/UmzZaTKQ6V0l3U5hkSUXemxbQOyNCzhueEFI/2A/6KtY4mPkZHE/i0GqPXZWphJIoYO
	 Y9Qz8CxCE19PnsLRzV/cZ+T8+raf053wg42WGtV5vr5V5cnKQ1fzv+KBkV++5QnC0w8eV
	 nQoZU5b0C0/4jZjoK+uDHabXjlTNh7x+R3Fu1JWiVSEG16ETZejm2Y4HWG07pYvB7OQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797029601;
	bh=CiCWfaaKsaGyf0BT1AXqLOBSjyzfIpKAIrUTI6Q+k9I=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ns1lc843i7MqRtSQ9t9aMUIRA5RGtGQM9SpbINwnKDJo4l7N2entLwNvXhu4GTHmZ
	 RLPfiGlyNB71QxBos5w3yEWMt59fHKwKIKNdkHD11QoNTI9p32xrfYzku6T6zoyAfk
	 nQb04NpiwJRms5lyc3ZGH79xnaVgS5kI/AAg6caeJlmbEEWrd78/1UMTJdlURM/ezw
	 +I7DbbMw9CunoQf3rPDQiF4H5jNkXtljo9k9QtfyiaBpGiRSmWvthAOtvDRXw4iWyx
	 BnN0rm13ezWteC6b4Z1mkfHdUqDVv7NLx6lAIS764Dr0lcRGZF1uPk1oxIrJgyx6yP
	 xXNPx3PyDIQSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 63A7B406DF;
	Fri, 11 Dec 2026 22:53:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2295F364
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:53:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 08C0E81240
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:53:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DmjROXHbGv-0 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 22:53:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5F6A681237
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.13;
 helo=mgamail.intel.com; envelope-from=anthony.l.nguyen@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=bDJ6ZzGL
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5F6A681237
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 22:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797029600; x=1828565600;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=CiCWfaaKsaGyf0BT1AXqLOBSjyzfIpKAIrUTI6Q+k9I=;
 b=bDJ6ZzGLAIXf3kmAHgMKaN/thXkka2XwjfbxR24Miy2k/oObDZQ5mvPl
 GjbRYxioLXytUFKf6SLe+u5M2GsK8I+rmvhD80u/ePxusrV7+OwiuU5+L
 jWEZuGDo8gXNa1is5qLK/A7sO2/atJ+O0kan0HfZTgd0J+u282NcdECg3
 fTG/6sWxkErDQ4J8oppPLwVN556xpzpy+Y44NzBm4li3vFSMw6WDoN4wp
 x4W/c2iudo08Y3iiKTaoJ3C0hheI6i08Ycv+YzHouII6pLEkUCryNHKWl
 GjtWgTmlBdaR/JKVOjEdhYh06wiYmgX0yImCZrbGBPC7Or3IuCsYdNB44 g==;
X-CSE-ConnectionGUID: FXyfHTqKTk2WJ5fC3IOcIw==
X-CSE-MsgGUID: bi/8qbcaT+2+CWxHcdUr0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6039739"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6039739"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:53:19 -0800
X-CSE-ConnectionGUID: mv9V9W4dRKWWNtYisX55Uw==
X-CSE-MsgGUID: aPelvq9VQHSpONP4yGOJ6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15771216"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:53:19 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:53:17 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 14:53:17 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.59) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:52:58 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by PH7PR11MB6908.namprd11.prod.outlook.com (2603:10b6:510:204::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 22:52:54 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 22:52:54 +0000
Message-ID: <96ef5fef-7376-4cee-8825-490f2b198281@intel.com>
Date: Fri, 11 Dec 2026 14:52:51 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] i40e: report media type BASET for
 1000BASE_T_OPTICAL PHYs
To: <sashiko-reviews@lists.linux.dev>, Alex Guo <alexguo1023@gmail.com>
CC: <intel-wired-lan@lists.osuosl.org>
References: <179682504540.1751088.2207882516178221625@gmail.com>
 <sashiko-outbox-261227@kernel.org>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <sashiko-outbox-261227@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0060.namprd03.prod.outlook.com
 (2603:10b6:303:8e::35) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|PH7PR11MB6908:EE_
X-MS-Office365-Filtering-Correlation-Id: e5c08763-9d72-489e-e35c-08df57d97dc5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261028144727099003|261026121527099003|261022075727099003|261009223027099003|261026140227099003|261022105027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: H8jpaFMJ1DrWblsv87qG/i2C/8UbWL7NJTLaBNMT/AeIJpY3w7VD02EeF9QGuO8sCsK8q4G5ccIM0F1zWSeJ/bKDyt7BkdZjCxhOU2inclrY41qZYW7G7woFODQDJgKVupw3ZeAd8u3hkEstWMyw8lYku4M4h9amMplDjlKIQIv6rJ9xvtDDEIpfgcaavt1Ax+lXqFgjBnx92hYJIDob9Bigs82WC7eE9ZVunqa+8FzN07M5oWbj2wvi94PmM6MtYCG7fLolqjRnhXfvW2SmhWsAN6zu9DXyiGAEr+duA4GeED3amryMH3caHCpsVlVoVAeOA2hVpiCLMYWgsml945ZpWvjFg9qrmJw1d88rFmk8YdB8RQXFFiHvhJ93cZ3NrwBSZysEze///ZpegXFI1mOi8vlyETKrghby+emU7ldukNm6KxCKqbIbGAI+dbdXR68yDDmmZWRXOW0CZSiQIcgQBgOyYMc1vtMFtpJeSoG1Kj/0FsIb+9quu6zkoD6StsEvsxTmjDrKTLbwnq/wCei6GYpjAFA2tKJ+Pns9TT6g5TSfE+hwljnPcK/OirMa1n/PqoQumwkDehCF2fwt7MxWUPsIso36CHMaegS1FyrH+rv0gfTwDRFWlJw5wDwHh3OBOllf+ebSwwcM5XTOxEF+LoXK2aN1CNIqfpZu3sc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB7710.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261022075727099003)(261009223027099003)(261026140227099003)(261022105027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MkVHdHhoSEFEVGVCbDNVQTJ0Q1FuZUdXWGFsRnN3amNIcVFIL0lHTWFEQk5m?=
 =?utf-8?B?TEFkbjdzU0laUzFuNzVOWjhBYU8rRnh5K0lkZlRLamdKOHI5d2dJZk44SFY5?=
 =?utf-8?B?bEhKU0xhZXRielJUcUw3VjJCOTEyeTY3bUhyZjYramFmV3NZajJOT21abEhX?=
 =?utf-8?B?TGFFbWRQT3RweFgwNXRPUlBTVkw2dExneFJxS1hiVUxoazlQNUY1MWpKYzRn?=
 =?utf-8?B?NUdkTnNRUEdIVG9zaWJuSmdHSnliV3ZEc2Nlalh6dnh1SC9abXg3WmM1QmNt?=
 =?utf-8?B?RHkwU3p2b0grdmNWcGNxTEpPT1hyeE1xb0ZZMWNPbzRWQkVmODV4ZUlhUEhr?=
 =?utf-8?B?cG1aTlhYb2ZYT1A5THo4L2lpcnlpanVxdUZwSitPaEpyN0hkY2owVldiV2R3?=
 =?utf-8?B?SDBXenZLOHJka2d3T0xsbDJ5cFA0UXFuUExLalFkUnFxQW9nL0oydGhzTkRx?=
 =?utf-8?B?RllCcGRwWVFTR0JNWmdBZW9JcjRXV1ZCYzhRNCtDdlAwQzBQcFpCRXhSSUth?=
 =?utf-8?B?SkladjI0UXpPS0dZV2VScnpuTU5jc2pYL0M4T0VoRzdDT2tCWGpUV1dlbGZh?=
 =?utf-8?B?Tng1Wk56b1F2U3ArL00vZXFLNjNKb2k2ck13YTZyYXJjaFlSNFNYSEQ1T0Ft?=
 =?utf-8?B?d29vZzNKZEdXbnlaRUJmVFlSUUVEcUhTa004Zk5YbnpIeFVVQ0Uyb1VCZ0NF?=
 =?utf-8?B?bXQxT3M0SXhDU2hWTzhmdHVNRkhZR1RSNCtkUU55NXdpOU1XczA4RHNjalBt?=
 =?utf-8?B?dEpZZW8zT3M1WnJVaS93Qjg5YmRjNU1aRVVQMFlGcE83YWZvcFlxL1NBZ3F1?=
 =?utf-8?B?RitmSVRSSnlOMDVFZExGSTBJcjRqNm9zeWQwTHlLQU83MUVDRGtDeG1mcFc1?=
 =?utf-8?B?K0VJQzJCWGQ5bVFJQU1lWVppNmZqektiNjdzVTVKcEZ2d2FZZnJRbE94MkNm?=
 =?utf-8?B?eWRnVlNRQ002VVFzZzk1YjQ1c0JCRkR1Q1RSb1ArQm9lRlErZ1p2SWdIMkJp?=
 =?utf-8?B?WlpEUFdyMlVxcVVVWFlhSzhqVkZhRnRuNjFjYnVKRlljMHQ1cnZaaGx2NGg5?=
 =?utf-8?B?VkxaMVc1ZFpIY0Q2OUtMdng5SDJYL0hTSkZsMnh0R1hMZlNNY2ltNmhndmhE?=
 =?utf-8?B?emxKbnNDT3ZLc0VQRjVxNWlEYUM3a2JJR3FKbEY5K0J4NzVVK2h2SEo2ZXpH?=
 =?utf-8?B?bDdsTXo0VWNFLy9rNUl4RnEvMUxUOXpERFhaVEQxU1Zvcmxqa21WYWdEV0pw?=
 =?utf-8?B?UEh4b1NGcTY1WGZoaDRJRk5PUmVCNzhjbGhWbVBOVTJGZjNPcTBBWEQrTy9V?=
 =?utf-8?B?NTlOL0tpNGdVdVkyc3NkaWN3SUszQi94T1VFcVlNVndhZ2ZCTnZjdmZmay9C?=
 =?utf-8?B?aW82Y3c3VUg3SUNPTXRKV09PblJHMEJJa3MwQ25QV1EvanUzZEloeVpSMTVz?=
 =?utf-8?B?SEpyZ2FvRXgxNSsxVXlvOTZqQ2NrR2k0N1pzQnJLMlJ5SWVyTE1RVWcxVkRh?=
 =?utf-8?B?WEhYUkVSZ3J0MEpwSy82Zk4yUkgxQnR2WjFTa0IrSCtVdUtKckwwRmg2SVBB?=
 =?utf-8?B?bGpjenBjUkJjQ252YnpBcXduSEx0M1ZPbjlSL2FJVDhEeldvYUE3N2VZUW9T?=
 =?utf-8?B?ZVZITkcwcUVJRlVjUzBXN1hQNnJPUUNjdnlTTllWKysrTTYvUFVtZlZON1U2?=
 =?utf-8?B?ajY4ajYyZHVHZGtSR0VtUi9PWHU3SUdpUzFjUnlPZG1rVmZYS2k5cTRRMWZn?=
 =?utf-8?B?VTIrUUI2OG9EU054Mzh5RDJpVjNLY0M3WFBkWEVCSnV2eE1kSzJVUXNmWWxV?=
 =?utf-8?B?cFVmcy9sVWNxNEJySzNvMFBnUlRwRHR1djV1UVcxZXRJcmZGUnZsdjhCdmdZ?=
 =?utf-8?B?QXp6NHBoTjdINGlMM1B1OVdLbGFoTUxzVE5lTitpK0tUU1ltNDgzZlhIdFh4?=
 =?utf-8?B?UWIzdHRwL01HK0M1T2JLeCtzRXd4RHMyRXFEN1RYT2JIRW9UanZKS2FHYUhQ?=
 =?utf-8?B?WHc4cHBSRU9mbEp0MVBuTXhzaTZmRXZTdXF1cVE4RkxtbWdBTkJZcnk2dVZH?=
 =?utf-8?B?RmVEUWpHcTRHaXc1SytLeHJsL3VWWG9LV2VKSGpyc1hwdk8ybGVWc01lM1Va?=
 =?utf-8?B?RlYwZ2NsV0pxdlJzTzdLMmFGRTNEMzArMTRUUlJrc2VoYnRxMnU0NWM0eVJh?=
 =?utf-8?B?Rzl6a1J6Ymg4eEx6ZTFHUTdHUDZxc3RQRXUxTCtkVzg3dS9nUjNoYW90SmZk?=
 =?utf-8?B?RmRlZFJodm55bkhtNkFzdm1CakE0UzBTd3kxU0h2eGJqNWFoUm9ZeWlZYmIw?=
 =?utf-8?B?WXg3b05pMUFWblB6ZGQxVUNBcWxTekwvVk43eGZRd2pTcEFFVFljdz09?=
X-Exchange-RoutingPolicyChecked: dZWUTEPgj2pPHcMqXGvyQl62u4ETUUz+GbXZS5Om5HRrXZcUmNKaVSKieZe4CKBKOFoNKsCtM6wy61jomF1Znt52FqRJFwgkCvT3B2bGi0k/lz5oNX+jdwFIEGYLO/aSZcUhaIbJj99nvz8zo09CDjW9ROLHjv7N0VOLsNgttThbA/wvX27dxZcDLovYJoJjhZ9oIoQOuO9Kqsu7TvPWtfBxVjeajggcwDhHZ5EvXmJONf+M/sf6G5a/BFJ1zqND7TA+s2bnXw9lY7Z7FFh0T0d1cIuR50o1y50GV3WX+lvx8JtD9kg0WPDkB6i3h6q70E8b0ckZyLFQpahcIoKmnQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: e5c08763-9d72-489e-e35c-08df57d97dc5
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:52:54.2048 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xv2rQGym6mn6jWmU9u1aC0Hb4GwpUKe6YW9JIqXBMX/rk0aDt1j3J8IJxbuXSC+6018EjPceu6zLwPVsbN4jvHhD5vR2YV33uLOec+vZlwU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6908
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/2026 6:04 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] i40e: Fixes trailer cites commit predating
>    I40E_PHY_TYPE_1000BASE_T_OPTICAL
> - [Low] i40e: commit message misstates PHY capability mode for
>    1000BASE_T_OPTICAL
> --
> 
> commit b6aace5d47f52837185cd03dc9cc7f3cf64f55f5
> Author: Alex Guo <alexguo1023@gmail.com>
> 
>> i40e: report media type BASET for 1000BASE_T_OPTICAL PHYs
>>
>> i40e_get_media_type() maps PHY types to a media type but has no case for
>> I40E_PHY_TYPE_1000BASE_T_OPTICAL, so it falls to the default and returns
>> I40E_MEDIA_TYPE_UNKNOWN. The ethtool code handles this PHY type as
>> 1000baseT (i40e_get_link_ksettings() and the PHY capability reporting),
> 
> [Severity: Low]
> Is this accurate for the PHY capability reporting?
> 
> In i40e_phy_type_to_ethtool(), I40E_CAP_PHY_TYPE_1000BASE_T_OPTICAL is
> mapped to 1000baseX_Full alongside 1000BASE_SX and 1000BASE_LX, not
> 1000baseT_Full.  Only i40e_get_settings_link_up() maps it to
> 1000baseT_Full.

I believe there are still issues due to this. For the link up situation, 
i40e_phy_type_to_ethtool() is intersected with what is set in 
i40e_get_settings_link_up(). Since there is a mismatch in reporting, it 
won't match and set as unsupported. i40e_phy_type_to_ethtool() should be 
adjusted to match the type (1000baseT_Full) in i40e_get_settings_link_up().

Thanks,
Tony

>> but with an unknown media type the port is reported as PORT_OTHER without
>> the TP mode, and i40e_set_link_ksettings() refuses changes with
>> -EOPNOTSUPP while the link is up.
>>
>> Treat I40E_PHY_TYPE_1000BASE_T_OPTICAL like I40E_PHY_TYPE_1000BASE_T and
>> report I40E_MEDIA_TYPE_BASET.
>>
>> Fixes: be405eb0e47f ("i40e: get media type during link info")
>> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
> 
> [Severity: Low]
> Does the Fixes tag point to a commit that predates this PHY type?
> 
> I40E_PHY_TYPE_1000BASE_T_OPTICAL did not exist in be405eb0e47f ("i40e:
> get media type during link info"), so backporting against it would fail
> to compile.
> 
> It was added in f94234ee6d36 ("i40e/i40evf: AdminQ API update for new
> FW") and wired into link-up ethtool reporting in 48becae60f7e ("i40e:
> Recognize 1000Base_T_Optical phy type when link is up").  The Fixes tag
> should cite one of those commits instead.
> 

