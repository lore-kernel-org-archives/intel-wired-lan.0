Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322E8606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 15:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=XhuYJiSj;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c7ziDnCL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0E90480D86;
	Tue, 22 Dec 2026 15:27:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EyMVdLRyuNLy; Tue, 22 Dec 2026 15:27:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7CBAC80DC8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797953241;
	b=sAXvfG36pt50XaxraKDQbNK1MP32NtKhexcM67AqiyBgP/1dRwBtoNQ3WHkFJh/4rVxH
	 jArl4IzmcoeDbQ9axNUdZKJHRpklb7QGoA6RPBVZdkJbmQytkzLAjCr0PHnnvMg6CJhI2
	 jI1x4YmiXlEpilE8Ua7ErYUAT5mDBJgfxDf6fS/7AHGSoFzAMuqFW79UC8ePVi87LRuGX
	 DTbW5QOkD9Y0ebZbsRLx/NuRbI7tiZ+LHi5nhH5QzvGUH5NRyEyD0jEHfFMalw9reWksq
	 inAXzkzLBTthtkNBV22beF9qFMYvvyyFg36SNNg50nKJ/wAQuZj3H8bxauwCPOZLd8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797953241;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:Received:Received:Received:Received:
	 Date:From:To:CC:Subject:Message-ID:References:Content-Type:
	 Content-Disposition:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=uC9Bi+QaQOqiwkMxD5RasqYaV7gHUobgHqtWyn1RDbc=;
	b=mJehBfqhvGqMPg/6+c/aRsTO2CEoPAOn6BeiETJAUsCTfMh06Em/mcY1pu+0/mm5xRbv
	 SKrMxzgDuvkRfO3YR6yCe/byunyoIsK2FCN1Z1PzWL42NRwJFOD4lm1dupuqaw1bR5y2q
	 vui7J+XmlQxqqrYkMIcVl15IwiY2tT9ukULJxBAL1ISJVAgHaq6QENQCxG2sQfRAHPP65
	 C0FtNrpORG/Q6Rf7dfqD6Et0NzqQnJUGsFzy3zV2DXR2rOHPQGonbo/pex3lp3y7hMBef
	 avjzoDaP8NMvdxunGnun+MN16DSh/vXBERCbsmH3wZsYx84CY5UPEcsBvyQJWDCJ1Wg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797953241;
	bh=uC9Bi+QaQOqiwkMxD5RasqYaV7gHUobgHqtWyn1RDbc=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XhuYJiSjA0WGv233f92TkzG2UmBzsEuXEfsPUfgbO15sFM2Y5SqDUEFWsrtPyn5IH
	 gRkEtgkIsUAXfr2YW6Yf4x+e5ErCyphy1j6G/KVTY74gQpxtuYddwkqql/L4+4Yt7I
	 o0Y4FdqNhweJ0OvrYPAkwcmMaQt/jJ8oD6O2I7VLTLGVo4T+mcBInFtBrls3fnRHgt
	 CAkOd55NQbEVdQC/2Td8KgNG/9aR4M9lHbvVoLC8cASLEL6NapS3ELXwFhX9fGzCfp
	 zk2h4o8LcMB0YvsATenuLELxUYO2orQlWbBEbvJfNEicRglUAOiISIawm/eswy2cFn
	 RcYWKZ1cjrfMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7CBAC80DC8;
	Tue, 22 Dec 2026 15:27:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A26E6105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 15:27:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 93C3460897
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 15:27:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uoF23E52xWxH for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 15:27:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7D6DA608C7
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=192.198.163.16
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.16;
 helo=mgamail.intel.com; envelope-from=maciej.fijalkowski@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=c7ziDnCL
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7D6DA608C7
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 15:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797953240; x=1829489240;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=uC9Bi+QaQOqiwkMxD5RasqYaV7gHUobgHqtWyn1RDbc=;
 b=c7ziDnCLK/xuYdX/gGhY4pPLC6iNCDZaLm/D29YdYwwjh5J0qHSVyog+
 A9CkSz7ShCZgYSBj3gz0zKidYKPi53dQsdVBAImawBHfmeWa53sKAruLr
 asO7o4Yn/8p+i9a38c6nRJtrx1iHw2hFwuR9CIoQG/CAvjHZwihHEW0oK
 6WpuByZbCh3omD46a0NXpLhOYwwaJ0T3SnCGd62kDT5zf18x4CtJuNXR7
 MXjk87A+haNhQ5usxSbKyEZXOTQkIr+QUxYgvRGeAGH0/YuSYARfCObhO
 yDpqNQD0ud3cqe5Y4Tbwwa+boUf46PjbWjxQ/7hfGwfOVB2w42ZS8ukWL g==;
X-CSE-ConnectionGUID: RF4cIy8uRr6YhdSsXqDdwQ==
X-CSE-MsgGUID: GTWN46VHTj67X0srkWFzxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7087147"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7087147"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:27:19 -0800
X-CSE-ConnectionGUID: B4EmB0G3RVSepgGrtqJuig==
X-CSE-MsgGUID: hQ1FrMOVTGqKpvBU4uixsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19779896"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 07:27:19 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 07:27:17 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 07:27:17 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.21) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 07:27:17 -0800
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by SN7PR11MB8068.namprd11.prod.outlook.com
 (2603:10b6:806:2e9::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 15:27:14 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 15:27:13 +0000
Date: Tue, 22 Dec 2026 16:27:02 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: Thomas Fourier <fourier.thomas@gmail.com>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, "John
 Fastabend" <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>,
 Michal Kubiak <michal.kubiak@intel.com>, "moderated list:INTEL ETHERNET ICE
 DRIVER" <intel-wired-lan@lists.osuosl.org>, "open list:NETWORKING DRIVERS"
 <netdev@vger.kernel.org>, "open list:XDP (eXpress Data
 Path):Keyword:(?:b|_)xdp(?:b|_)" <bpf@vger.kernel.org>
Subject: Re: [PATCH net] ice: unmap the fragments of redirected XDP frames
Message-ID: <ayqWxlmpOitd3aXU@boxer>
References: <20261218102918.88855-1-fourier.thomas@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218102918.88855-1-fourier.thomas@gmail.com>
X-ClientProxiedBy: DUZPR01CA0112.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bb::11) To LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|SN7PR11MB8068:EE_
X-MS-Office365-Filtering-Correlation-Id: 925c0ab8-b3cb-4b0a-49a2-08df60400de8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|11063799006|22082099003|18002099003|261009223027099003|261102123227099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: kzUak/p8JczOJvCmO+s5Fs6K/ZHCfGTLhBK2aXQ/18bCncO4C2yRy6TxcQkDb4UlzQLNsEvVLG9SKlNQtOe6QMWaWi4zVgRTPGuL6URL07p8A7iTpsqcTqV6j+2RHYBkmUV98OB1FC/s8A2IawMgS5M1ONwt+WrQy6kzWzamErfm1BxMUYNfVFJtytrT0iW8gu5mtanCHCnzVp5mXCggMVdgBMWeGrZTS8jZdEwzXe5UaVOc9DSnd7aci7qANkhNmhJPe/fuSj9TVDMHadkFa2IzHEB4C9p0j9dlys8r+0t5iWozKNBXbpUl1mt4bdbZK5+JBlwJJjRfkVRSfJJJAIjoWLsiX2gFu37PPRzZrVGUN70ugHEuDyNIjL4WcpQ77Qr21nqV1/HPyGWmh0oC7JBTFbQ6v1caiW9GF2XTdF3IrTfcrBTKjDPEUN0mVHKwzCr+s0ELiCVXP8Q5pP43mrqwjMgpnKa23NnipnCIbyfQivUPxRr+rSrz9smiJcOQKFGmRY7Z7fiEI2ivduse+KCQNfplxwy2xdxL2AMFOAC/E1/iC919Avt86rzLJLrGd0/NF9zjUb4QQpxaNvucWf2J69MBRkWWTDP/JnCxzjdVulfGxlwLEaNzVxFlUryjbNEO1KW4g7T8BR9Sd3RdQFKtyxpPTbB7VvI0A3Wripw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB868673.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(261009223027099003)(261102123227099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dfkraZZlN/U4V07DfvaM95r9PrF7Y1hHNBQ9tfo0KPzdWeOFzQgjP1Ei/0I5?=
 =?us-ascii?Q?MEEA/aU1PCKUsU/9TO2qTLY2qLbDX3SCOxy9zZY6GP+X+vjYKZiCfh29+Q29?=
 =?us-ascii?Q?BE/mSGyFNGnY2fjYNV9TJdH7/iY/kVucowY4Ikcxy0C507BAGG3LGMG8fjq7?=
 =?us-ascii?Q?weur+gBIgkbQrG71PqZnoarIgA3sK08OmzcNBlm7/cOH7Tnt96e49b7xASRp?=
 =?us-ascii?Q?IcDC6efcUByoXDW2ZG/KLUAzGA6K4QbMfnbVsVNq+7bocdYRN01/3vd6VbA/?=
 =?us-ascii?Q?53ofLtjxQcX0KgITC2onHVBWbamRV6mvGtdkkP2q6VA99dHlVSIAtESRfA2W?=
 =?us-ascii?Q?gzRV0eWsvxQ95nutNc/F2dCETUWnu3nAhbhj0rHHoXL1HIUxEPJkIDxLgIjk?=
 =?us-ascii?Q?vk7hY5+weLEvaPZfJ9Rt4LbOMwALlVAc8FMqwCMCeZMuLbh2Egyq3gj052Eb?=
 =?us-ascii?Q?0IrCtFUibWgIBiBjJfN/cYKzNjaR1sCCJaak/nfyMx3yREvSaDv7K6WV9DHw?=
 =?us-ascii?Q?vVQWYz0vkuBS5EVnCGlhzjv9Zu5t7z9oEqYI3ZtNHZTlEHCIs1AO3I7Qvskh?=
 =?us-ascii?Q?I9dVunqQpN4oTfdIuqxgMOGQ647pjOMmq5djAK6LjhnYvV6rXu5GYHM9VPJw?=
 =?us-ascii?Q?60EChlO8O7T7eCznQQLEI0VvNJDddONfhB8aTxABAAlQzx6n3e6yaPWTXvs7?=
 =?us-ascii?Q?FewBv9MsqyCYz6D4rc62h5nOVHbWxfWj8BHHhDNN36j3KphRgw8x/FKL2bQ7?=
 =?us-ascii?Q?RklLU9E5/fJ9Q8c+YnhCFyrK1x7WS0I67IP503nFai27uxWY+qvNDNXNQ8tg?=
 =?us-ascii?Q?tC87DoeUWtjEm/xCZy7YVpfeOf+/+9+G2QYUs6anAloSxxLPi3Xy+h7bO8I/?=
 =?us-ascii?Q?XCq869WyoaJsbNf4n62h+C+hWP/9ppiYDuKevRbjil8BseGti4oA198hmg+G?=
 =?us-ascii?Q?S17ti66hB3zdv2tiLkp8JB+BtcOL32F2JZp6QtQS8Lq8TVLlPGuFBlax6cWH?=
 =?us-ascii?Q?lnojAsRkF7SQUfPjiaiiUaBMvhrZJZUuLFfEv6KvrkBA3jL6/TW6iM7kUjvl?=
 =?us-ascii?Q?SLXXkGvQdDHphesW6dqCmoLfH/1/lGiqkF+85Y5+FczuwMmSjQZ2rty8VtXp?=
 =?us-ascii?Q?GMt5uu2fhfYwS7eLrxfAWBWQB6MwOrclnd0/K9CIRvq0BbeavHCE4DHU/eCt?=
 =?us-ascii?Q?luNmWXi0eD8Jtqx4+0lbGDwQ9SCUw3hJLkYS/QtKvG8LveO2K0UXstIkXfHA?=
 =?us-ascii?Q?JGTwfBN1t13xDNJuTdCWYApNAvX7RORYGN1NZb3HYifq2SLZ/Vt33x6BKZ1j?=
 =?us-ascii?Q?z998RR1Kh2Gjc5S9AnjVxfubUCOa3V+V2bw8IL1g2GgHk/wFQPC+HP7/GXuv?=
 =?us-ascii?Q?+4Jf8QuMfuh7OKK7KHyi91W9n5Utfu+MX7huI65AVLu5cgWdJw6TKDMrRdn0?=
 =?us-ascii?Q?mvgMkBQVB2dLQQxT1Zmn9eEjqV9tt7J5meJ7NlbUwEpFMIVLqJQqHQ/J3iZj?=
 =?us-ascii?Q?YJeEkSP58SZH6EYpC784Dp1wlr9yc1vEyiuWa7owxcowALIQit3LZ9xpTGPT?=
 =?us-ascii?Q?vSJdrVrqyoWye0yPGsO/mS/V1dSX/BERvmshvTuOHap0VOqgUnJ3P1W4hYhu?=
 =?us-ascii?Q?aWm1TYkyi0+in8BcJN4wlvmoAgj/IN3bqSQijGUiFdJ7EWObW/DfisMST/ao?=
 =?us-ascii?Q?HxcStWzIylykCQ5mgIZkPIJU4M6YAq0u1yjZ+drFkJN7Ch2FzgV4hweHoPmQ?=
 =?us-ascii?Q?XBCVvSN0kowo6l2lKv2fXpyiuAkd6d0=3D?=
X-Exchange-RoutingPolicyChecked: kYzUysUa3f9rs+lg9pHnmf8IQA/TR95V19o4i6J1bQhnJtF055G6ep0OgQ+R+3FECYYB9Bu6uUHIj5px2KQGRCao6XVZ78j/XZ6ZijHEwVMmTEuNhmBXBOYIOBTuwsSKykd++hWk0lEnrfid8ZFK8avs6mzlwY29bwtmhfpTULQ9IVAXXfQbsMnuLH7Oxn6IjguIZJWV4zlYIesVC1yNCBSYG5j9iZpOZ3F2lfL03A53rGUtVUtiC9j+1FjR+w45//csOubr+p0vP8MmE9cZHBOWHlbFzdgEWjDkP6lT/m8luBnqZa0kWrViEUV5EhSzLvi+9QIY+DuImgnATzglzA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 925c0ab8-b3cb-4b0a-49a2-08df60400de8
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 15:27:13.8305 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DiMmIL4Mh/hHRlkFsIL+HUK9E9qvBKFd4B0edyxeBI4lPNNmzwJoO5Nl8Wjzx/Nnuebhc2gCnJdurvk0KwXcYmlR3xeKsvfE8qsc4vOwPlM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB8068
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 11:29:16AM +0100, Thomas Fourier wrote:
> The fragments of the frames sent by ice_xdp_xmit() are mapped with
> dma_map_single() and marked ICE_TX_BUF_FRAG, but ice_clean_xdp_tx_buf()
> only unmaps the ICE_TX_BUF_XDP_XMIT buffers, i.e. the head. Possible DMA
> mapping leak in ice_clean_xdp_tx_buf().
> 
> Add the ICE_TX_BUF_FRAG case when unmapping.
> 
> Fixes: 93f53db9f9dc ("ice: switch to Page Pool")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>

Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

> ---
>  drivers/net/ethernet/intel/ice/ice_txrx_lib.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
> index e695a664e53d..9f8fe10399e6 100644
> --- a/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
> +++ b/drivers/net/ethernet/intel/ice/ice_txrx_lib.c
> @@ -280,6 +280,10 @@ ice_clean_xdp_tx_buf(struct device *dev, struct ice_tx_buf *tx_buf,
>  				 dma_unmap_len(tx_buf, len), DMA_TO_DEVICE);
>  		xdp_return_frame_bulk(tx_buf->xdpf, bq);
>  		break;
> +	case ICE_TX_BUF_FRAG:
> +		dma_unmap_single(dev, dma_unmap_addr(tx_buf, dma),
> +				 dma_unmap_len(tx_buf, len), DMA_TO_DEVICE);
> +		break;
>  	}
>  
>  	dma_unmap_len_set(tx_buf, len, 0);
> -- 
> 2.53.0
> 
