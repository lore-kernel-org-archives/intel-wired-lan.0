Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29ADF606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 14:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=97Cisd48;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KkglVQV0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0052980E6F;
	Mon, 14 Dec 2026 14:29:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 18iFSKEICGrS; Mon, 14 Dec 2026 14:29:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7FD6C80E28
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797258580;
	b=ezHJyrfHoebW11rFO2CcFgaUm8zQxXCtlOiQislScZr3xFtHaTJaSBRE23mURu+IgoYf
	 Jvjou5BIO3KvTQfJ5M2YiOinPsi7gIydlIhxsOcwT+HOGc/zFLlXTAN61gPeaD4Y5ISKR
	 QYwgGS6OiWu0/1jOCxkRlspjGSjqGj5Bic1Wr0r3Dtw1x+dx64kZYIA1j/MVwYwj5SQxY
	 k0g0lsHxGyIMmcVEcrFw+KGXPFC6mB4kD/uK6aZRXktgXAXAh1Y0J2ZS4a1y5kmiMWxER
	 uCnE8+KD1TpRXNHaFijbgOwxjscNSp/WJMmf7Obi/+KCtc8jFr7GkUAiRsw3j9OWwuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797258580;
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
	bh=QwauBAnREqo8NKLPEaXayis/SzdDNLxI+kl70RDCOVw=;
	b=G0yu9PT0E047xSyn8hyjplBLfSDBI4eWG4yclR9t5N1yi8hl7+Qv1m2U3IK0vkSGi3vh
	 w1vecAmW/l2QWT3TAGkDTFDQSCYfX5l0db3aYzdYumlIzs0YaNH7ivooz61SJQMP93TuW
	 J/7hRbaqydymSdmryKhp+J5bkXYPL4xtMIuPQrG/sFd/ZmjYOQjRh6bb787qyPivbk4B5
	 W5mhWB3qleyczpr6J5rxazVHsYRop1tTZw3hOvYp7aI74waPGjcMpBQdOQbrAqO53uZS1
	 k3ZYiD2qgRwdRdBngYw52gmYkAzsJF34G4fmJMYc0pnVPyv14o8XpZ2vWhDoA358VbA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797258580;
	bh=QwauBAnREqo8NKLPEaXayis/SzdDNLxI+kl70RDCOVw=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=97Cisd4890L3+LrFRWfKC+hftXo4OeUKQU/zkQ2AjOdtYmpY0GoRlrzt4wbHir7LL
	 2b0hd/UdbJ+5PbM9StwpjdZCMdl3hbsaRH1Eqax/SC0Abw3yyK5AEPQ4HJGmnCNMo/
	 c4f3TGdULt/wE/OG2XRcHHvUEIHUvaDwZ1uQMlNhHzYVm942mR90kcOqxTRU9TBPMT
	 jLlAZpuphL6jrLWouvWr0NMk0P2ZaND1u3e7yHCOfv+UVAfiy+YC3BuXL3IC/QWR9C
	 BJU+Yt8vRAGDBFoQV0qmiVeHJI36IJhHtTuNqGnpGfFEAAZrLVLtgwy1cTR4d9Dqzt
	 QgyKcPsmzB51Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7FD6C80E28;
	Mon, 14 Dec 2026 14:29:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 986C0778
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:29:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8235760724
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:29:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wmfLMioCuAwm for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 14:29:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0801A60656
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.13
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.13;
 helo=mgamail.intel.com; envelope-from=aleksander.lobakin@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=KkglVQV0
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0801A60656
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 14:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797258578; x=1828794578;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=QwauBAnREqo8NKLPEaXayis/SzdDNLxI+kl70RDCOVw=;
 b=KkglVQV0f1U891R4ZyLZSv8Qfnj3ak68O4I+krkEDoHHsaSc8fRhSS0c
 2g2DNQQn2770jfjpFL0oadKO8aathflkAJa2G/N9mVtjdponIO3Y79C/o
 LI0RhNwaGYXPzlS1Hp2kbn0QLH6vOV34SvV6Mw4fqBRKaf4mHHMIXXYUc
 s2LP0GbDSjPjXCAD6YHWf+CBUomwxPVy9Gwyj9g2kPMFFH29rqg8Wxby4
 xRAtQfKiBE46rK5D3cBK4vW0lI26fJs2mMAWvJIZ5bCoV95i0GVhZw7Qi
 Q+r1wmLkuyK5b30lTT/Fl0uNsytuBwmrsgEjjMwL1bM9yLHsT7Y7nmc6n g==;
X-CSE-ConnectionGUID: 4RwtXloEQ4aDKt7e10JZ3Q==
X-CSE-MsgGUID: /gDuUnnfRrS4qgYLPCOJMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6264903"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6264903"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:29:36 -0800
X-CSE-ConnectionGUID: p32oD02KSV2ZjDrnA8JWGA==
X-CSE-MsgGUID: keY0R/FBQcqS4UTMlEb1+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="18385025"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:29:37 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:29:35 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 06:29:35 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.2) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:29:33 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8718.namprd11.prod.outlook.com (2603:10b6:8:1b9::20)
 by IA0PR11MB7743.namprd11.prod.outlook.com (2603:10b6:208:401::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 14:29:29 +0000
Received: from DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c]) by DS0PR11MB8718.namprd11.prod.outlook.com
 ([fe80::6aa:411d:4bfa:619c%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 14:29:29 +0000
Message-ID: <d4dcfc60-cacd-4fe8-950f-db47e69295ef@intel.com>
Date: Mon, 14 Dec 2026 15:25:19 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 iwl-net 1/2] idpf: Avoid double recycle on empty packet
 in idpf_rx_hsplit_wa().
To: Kuniyuki Iwashima <kuniyu@google.com>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Madhu Chittim <madhu.chittim@intel.com>,
 Phani Burra <phani.r.burra@intel.com>, Sridhar Samudrala
 <sridhar.samudrala@intel.com>, Brian Vazquez <brianvv@google.com>, "David
 Decotigny" <decot@google.com>, Li Li <boolli@google.com>, Kuniyuki Iwashima
 <kuni1840@gmail.com>, <intel-wired-lan@lists.osuosl.org>
References: <20261212024044.658783-1-kuniyu@google.com>
 <20261212024044.658783-2-kuniyu@google.com>
From: Alexander Lobakin <aleksander.lobakin@intel.com>
Content-Language: en-US
In-Reply-To: <20261212024044.658783-2-kuniyu@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZP195CA0022.EURP195.PROD.OUTLOOK.COM
 (2603:10a6:10:5bb::14) To DS0PR11MB8718.namprd11.prod.outlook.com
 (2603:10b6:8:1b9::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8718:EE_|IA0PR11MB7743:EE_
X-MS-Office365-Filtering-Correlation-Id: 09869b41-e8f9-4e4f-c3ef-08df59eea93b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|6133799003|56012099006|11063799006|5023799004|4143699003;
X-Microsoft-Antispam-Message-Info: m7zZ08J0a2Vu9JJOHtFCkIe3ETbpWrYeQQPLWP7VsubIQl0l5hBfuxr2ujf41WXfArZ/4UxWn/WpVryZZyZo6Jo6TBrCtxeR59YsA95TXLRCOnas+CXRXevU3w49WdmFRiBigzCeMiYIO4mjswZkzAEv8A6LIevDaTUk4SPgd1+9vZkWkSXPQA3icaDki0qWgRiW5Xe1/h3EQRNcafOx8gLgJ8/8zGElA32yw1ltV+4L41TAw2HuXjGlfOwyLQQFDMSoXDZbdA+x2gMpn/rUCO5suLldWqIjlNHy8DoaPVLiXlsLSZMnqDTM5Cnb2RN/I/TqXA0SMDo+TG6zOJai2R9WxLnrlC/xtpJLZayHbfVp2REnASlvBtjejg+fTDexz76q52Kh/OIkMTLscLrTs8S2SaU2CcGO4Xggtb7ZtYBaZCbLw75nc+lRfDlrRvf4YJLL87Va3oNzq36Ger9xznbHn85FmrAlqxVHa/3fl1FloDTCnTszvpwOUooZCnov3zSfUUTR6vDw0WVJDMmlStMI7NkZtxFXSLsWwCbhqpUbkSwsPbdLKaefs0yX6z4RwfWT7lAGJ4rvigUIJCinbaYCDuYutOf6zN1gViCNMdkEemVBEwqUR18CgMAt43TpcUr0NoiNEZReTdh6WEMNfO0YuiwPdhp9BDGara05esc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8718.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(5023799004)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RjVjK0pNU1dWb2xRd01TS2cyWHNqWHE5b09La2pMdGY1VUd1VmN3UHhnSWZv?=
 =?utf-8?B?YnBFdHQ2SVBsYUdFdDhXTmk5VEdMaGtReEd5Q2wwamVZbTVMSmh2bTdjN204?=
 =?utf-8?B?b1kvaGdBRDd2ejMrbERhcU5ZZW9oS2xGMGdTMGZEcjJzeVpEYU5xTHR1UVhB?=
 =?utf-8?B?c2p4UFB3aUJrZXIzdTh5Q1BMSEk4bHFFcUFFclB1L2hsVTVTMzN4NkFsN2FS?=
 =?utf-8?B?UWx6MEF0QlpZNVFyWnpxOEhBUFhRZ0pYeFBhZHhFbTNoZ2xHYTZUc3pzMVR2?=
 =?utf-8?B?VU5kRGpEdjRMbXZUNW9UUS9xUEd1aTBzaHl5ZWpjbDlzYzJzbE1GRHVnS3ln?=
 =?utf-8?B?aXcxWlBFbXRiZ1ZyMWIvRUtTK1p2aW9oeE04eHZxOXpQekRkaE1Ca0h0ZDcz?=
 =?utf-8?B?Q2hmMmY4Y3ZSOFFxTXpnK3lnZEZRaXlMZUs2VEFmdkpzYWhGaUFDTnFHc3Q3?=
 =?utf-8?B?dTR0YjkwQ1FCbGhONnovN212d05TdkdlZ25TTFI4OUlYdVppbVFQQ1VhTXlq?=
 =?utf-8?B?MDNtS1pvSWloM1dpUHRzbVNJSjVKVTh2N1NXM2xCei9IbmgxNTJvbC9aeW54?=
 =?utf-8?B?aFozN29kSzVJb0JYMUVGZjlVZ202YU94RlgydFRMZlloQ1pEaFQ1ZmRvRE91?=
 =?utf-8?B?WWE1bmtuSGdobjUreDA4T3QwYXdpaGJnRVFCTk5YWVJyTkNxK1JTaFpkd015?=
 =?utf-8?B?eUtiaHhHNjhZU2V1WEFOM2dKS0pIOU9ibmNZbnJUSWw5K0NKODgxWnYwNjhq?=
 =?utf-8?B?N3A1T1pOckYzWTNUdGVwMXB4VnAxOCt4WHQ1QW1XTlRXRGZEM0dMalhBZ2dR?=
 =?utf-8?B?Z1VCOXVUSHFHY2FLSXNQaXhiRFpMWTVFUUJMdDFuQzB1OThEcGJQaDZvekpo?=
 =?utf-8?B?UzkwMzVTZFZrYURHb0wvV2V4NG5iWkExTWFxaERIaVA4dmlKaVgzMHNyWCta?=
 =?utf-8?B?SWZ2REhuYmRJRVJrbzh5TzlGRXlHdjJFY20wQ0xFeEw1N0oyUDNwMFoxRlRj?=
 =?utf-8?B?OE81T0JmVWs1b0xlVkVkSjhmTUNxdzFmZkwyUXlnRDFDR3ZpK3E2NUFWUGNh?=
 =?utf-8?B?bzlPRHhkZzRhZHYvcWluaUdJN25NcS9nTHFDNDRzZnplWVB3QUFCYnpiQWpT?=
 =?utf-8?B?amNwZVR3Q3pEdnhxQzJ6aTlCSTdFSUVDWVF1QmkrZTdtdHhNdVVvVDhlTTZ0?=
 =?utf-8?B?RG1wc0E1NjYydVR4Y1d6Q2pwVHNKaS9ndCs1Q2Q1c05JSXNzdGNRUDhTMVgr?=
 =?utf-8?B?K0grZGdacTllSFZGak9reDlVL1l2QTBjSFdhdW5ab282UXVBY1FsMnJoZGJB?=
 =?utf-8?B?R0FERzY3L0c4WHNSTTI5QlNZajFJeHY1S0VnOHNJcnZ5N0djeHZDN2o2WlYr?=
 =?utf-8?B?ZVoyUk5sdHhhQzMvZlJBZ1l0ZnNQRE9NcE10a3Jqam0xRTNBUFRsQTEwV2xI?=
 =?utf-8?B?cyswczdQN2tVZWtTQkh2TU5zSU5OVm92M1dKTGY0Y3duME9hOC9LT21KSVBz?=
 =?utf-8?B?a0V5N2t6NTBoWnhnK3Frb1dmTkdlemtIanRKMzloajB2VVlyVnRSQWVaU2ZO?=
 =?utf-8?B?S3QzTUt3bndnK3FvMHg2NGpPZjJ2dDA2UjZGbW81M3VGbzhGWWNvRHlkdXRl?=
 =?utf-8?B?RS9IREtFbndWZmlLNWpXVFZSVUlhY1I0eDJWL1ZxRnFjT3dCTHAxSlI2SjMy?=
 =?utf-8?B?MXNKTyt0QUp1WUR3cElCWXNrR2VBanpTVEd3OXArNHZVSmY1Z1VMcnhPbGQv?=
 =?utf-8?B?Z1RtZlVRUmtoR2dGcERlUDM5eWsyUUdvcEVvWGdjZEhSdWdRTC95R2tNNXFr?=
 =?utf-8?B?cjRkc2NmUjVmZGNibW5ZeGFTUkpiSnZqYk9qVS9WbElEdW9EVDlKalVpN1BR?=
 =?utf-8?B?V3NxQU5xbnptRnBTRHh0Q3ZQSHBYVzd0bkI0SjVrQm5TTVpERmNMemZDSDNU?=
 =?utf-8?B?S0RiK0RORUxFajRrWFkwUkJrbElRU2JjT0YrR3VKeTBINHZTZi9mNkpPdFEx?=
 =?utf-8?B?d3Z3Z0svalJQaUdSRG83QUZWbjFERlVPNWZkRnJvb0lsNlNZT3FSR3dXYnNE?=
 =?utf-8?B?amFTZktsSTJpYkRrdElGanlYOEswOS9qanVVWDIrQXBBMitWeEJOcmxHbW9D?=
 =?utf-8?B?ZzVhVmhKbXZoSkpkSzV6VDBxNXZST0gyNGRVYzNIcW95VUpIQXpQQTFSdkRF?=
 =?utf-8?B?V3crQ2IwbWo1MzI5YjNCK3RkY1ozSkQ4ZnN6bWpRUm1RMC8vejhmdy8xZ1FN?=
 =?utf-8?B?UGZ3T2ZrdC84Zmg3L2dKUkdybUE0U0RFTGR4b3ZvMmkyb1RxMjBqU0tXb2M2?=
 =?utf-8?B?dVlVSEtTaU5JRG1PYXRqT2FDY1dwWGhWRklOUEJLK0N4NlBleVNLMFlYY3dX?=
 =?utf-8?Q?fwP5PUnJPpWOy0us=3D?=
X-Exchange-RoutingPolicyChecked: DWAx3D+ehkg+mGqCcMHsh/k3iMh8umdJFkAErRoV6TEAEd2Eyw3B5MfX3mf6kZuSxa7LSSCez2Ct6bkrABpV7sooyDEBlf39AUVy+ul1adatjeKaARIRXTyqqXOb6Fv7N9+HB27KL+186L8JH2wbimKYr5nahQzlI+1iSj/xXXCNYA7GTkDq+X61Si9e+eKMR1NXGS1AwZ6VJyfo5WQfKe2keT26q9swjk4gzdtBLxzi/bOgrA9CACglJTcQL8u+CuN35+6T8/ZDqtOuJq/lT5bXN/UaBTznVptDAFlssqWbDqanQ3lZZbwoGlIawPNjqGQeR8ArV2CT05jCwlPUBA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 09869b41-e8f9-4e4f-c3ef-08df59eea93b
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8718.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:29:28.8889 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0T7/UjJmDh3mQodBDrl5yNWVbmfhFO3zSdLwjrUAqDL79SD3WkkbZCtx0IVZQ8tVK3Zio9N7h9cW3LWBsX83KYdAFk5XpuFnBu7BLp7syvs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7743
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
	SPF_HELO_NONE,SPF_NONE,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Sat, 12 Dec 2026 11:40:30 +0900

> When header split fails to separate the header (!hdr_len) and pkt_len
> is 0, idpf_rx_splitq_clean() calls idpf_rx_hsplit_wa() with pkt_len == 0.
> 
> idpf_rx_hsplit_wa() invokes libeth_rx_sync_for_cpu(buf, 0), which
> immediately recycles the payload netmem.  Execution then continues
> to the payload label, where libeth_xdp_process_buff(xdp, rx_buf, 0)
> calls libeth_rx_sync_for_cpu() and recycles the same netmem a
> second time.
> 
> Let's skip the header buffer overflow path when pkt_len is 0
> so empty descriptors are handled once by libeth_xdp_process_buff().
> 
> Fixes: 90912f9f4f2d ("idpf: convert header split mode to libeth + napi_build_skb()")
> Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>

Reviewed-by: Alexander Lobakin <aleksander.lobakin@intel.com>

Thanks,
Olek
