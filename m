Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691C2606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon, 28 Dec 2026 17:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=b5d3+Y8q;
	dkim=pass (2048-bit key, unprotected) header.d=live.com header.i=@live.com header.a=rsa-sha256 header.s=selector1 header.b=HzBW0UBN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 413A980847;
	Mon, 28 Dec 2026 17:28:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RSlFMntWfiI5; Mon, 28 Dec 2026 17:28:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5AD0580859
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798478893;
	b=gXeUSaOLDFFKq82QXeroFQdFl5u0/5nZ0ZQENhrHJdsDzQEUG/dzp9rkwRIYU9ABSn2o
	 k7nMJpxdcYaTFKf6Gzonh08IHCnOeXzOntPoaj7NBSlEnRqdqx8Gasaw50anSwmcJX0wa
	 WEftkMtEdyoFuwRxg0/q30zKX0UGgzJTkbp18GrvvEUorbRWHw8FiEn240GFn5+3daVS3
	 reqF2PZc3vT9nfVjD6JZRT0x4BZM3Zmrgtj5dajBKOoh/eJLSIVix1sjFBzOazlm9URtT
	 O+gqnunuH4g2XXdja6UgKk8Ywrw2lNw/Ks2TNOEc1KgWc52MTNHadQ0vjVKL1cRAqYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798478893;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=fTZ1ME+6bOxJHfPEv34OXY8u57uWoGOwLGmwbYiuSPo=;
	b=qaw4c6o+wlacQjbViLYujmE4tKf0Y10PC98raB1ku2PHjNzTXIIBg18KDwugsTCFSTgm
	 MyJLiT9ADyd0CbtYMvb5g/dH66MsRmAoJSrHWkbgkPQdQu03xZEmNWES5T2+lYwCUN5wu
	 gY+vxozekHufEnj1VGV4um5oLFLrn1N15MDjSGs3BpOGvOkMJakgBg96xMDAUIQLdF8WS
	 n6sryokMdClXdDWEhI4DJhCHaM3ngA571xEYy0AsbUOxKJYvDTPp1umnp1/wMt+FNroWp
	 pGIn4TdlFBGqcIIf/Cky/g3RV0mrARkbXlBxWxCeDQl9je22yaa6oGJ+v1afJZJFT8A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798478893;
	bh=fTZ1ME+6bOxJHfPEv34OXY8u57uWoGOwLGmwbYiuSPo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b5d3+Y8qvO+jt8TlU0NDsbyaTcmXAfNJ8f0x7I730lu/rBB1dIGzq1eH+JI4SYWh+
	 9hgL7IWISFsoY8gBTgTyQF1Z9G682LUm8NRBYoRObGJkMZhg5EKZDKcQPwqX/Xl/kw
	 CfvoSPncsKv4YXYCQPjpJZuT0rV3BE+8t/3rdEbRVysN+wYyyX9plvW5glrXcNzyTe
	 8WC9p/IZLgM6v8P+iU3Vtsnl/qfwlQlRELrZRMRAeNvXchAIrKLRwcFREZusqOLD3U
	 fGd/CTl19PmUG4FOF7qvz6RxBcLfvTz2V7gp0jrH01DSaP9eiO6mfNNGAFtDTt0xRX
	 krgwuwcLUp7tw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5AD0580859;
	Mon, 28 Dec 2026 17:28:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E8C1543
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 14:19:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DA40B60627
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 14:19:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n3q7QTcrZWjX for <intel-wired-lan@lists.osuosl.org>;
 Mon, 28 Dec 2026 14:19:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C8B62605CF
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=52.103.23.30
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=52.103.23.30;
 helo=ph7pr06cu001.outbound.protection.outlook.com;
 envelope-from=andy.staples@live.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=live.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=live.com header.i=@live.com header.a=rsa-sha256
 header.s=selector1 header.b=HzBW0UBN
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azolkn19010030.outbound.protection.outlook.com [52.103.23.30])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C8B62605CF
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 14:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=live.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fTZ1ME+6bOxJHfPEv34OXY8u57uWoGOwLGmwbYiuSPo=;
 b=HzBW0UBNjXzpA4vuBRDsyVUN5AAZAt6loL7vw4L5uuhJ30q/1hIWaJBeLNvP2lGOWTMcob+GVS2zSXoLPDNkA0FG5aC7e+2Cv13ExFezttjLvaGyBOt899nGfv7kWEzAtIpKJ1oe3VBL69VdHqfFV/b9MorZ6DnONOnOoPwaq7oNgiDtGxKYddJIhTSf7V7fKgLen6N8iuqvVAMmolfRYafqAfURwdJnFYTJVNv8+FChD6j4H8qm9CGc5G/bqIUUMi+DvwRy7JxZknZ4UYFBvoH0B7hHe3s+F7rjsJ8KgrECcn5maqAvIkE9OfDkomdi0M6VfocWu6550tbgOaFdeQ==
Received: from CO6PR05MB7793.namprd05.prod.outlook.com (2603:10b6:5:34d::13)
 by PH0PR05MB7815.namprd05.prod.outlook.com (2603:10b6:510:1::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 14:19:08 +0000
Received: from CO6PR05MB7793.namprd05.prod.outlook.com
 ([fe80::3c9d:2651:add6:c829]) by CO6PR05MB7793.namprd05.prod.outlook.com
 ([fe80::3c9d:2651:add6:c829%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 14:19:07 +0000
Message-ID: <CO6PR05MB7793E2D8C47D5E65B0A734ADF322A@CO6PR05MB7793.namprd05.prod.outlook.com>
Date: Mon, 28 Dec 2026 07:19:05 -0700
User-Agent: Mozilla Thunderbird
Subject: Re: igc: I226-V does not wake from S5, PHPM D3 link-disable bits
 never cleared
To: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>, dev@mser.at
Cc: intel-wired-lan@lists.osuosl.org
References: <179248925768.53035.1880576110074374844@mser.at>
 <CO6PR05MB7793741617B23C2386AE0D54F326A@CO6PR05MB7793.namprd05.prod.outlook.com>
 <d6eb92ce-62e8-49bc-b1a7-c247a08d34bc@intel.com>
Content-Language: en-US
From: Andy Staples <andy.staples@live.com>
In-Reply-To: <d6eb92ce-62e8-49bc-b1a7-c247a08d34bc@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CY8P222CA0017.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:930:6b::7) To CO6PR05MB7793.namprd05.prod.outlook.com
 (2603:10b6:5:34d::13)
X-Microsoft-Original-Message-ID: <f2bebbcf-6117-43fe-92fc-867588649a05@live.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO6PR05MB7793:EE_|PH0PR05MB7815:EE_
X-MS-Office365-Filtering-Correlation-Id: 1b66b021-dffc-470c-8532-08df64ed8886
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|51005399006|25010399006|15080799012|8060799015|19110799012|37011999003|10092599007|25031999004|6090799003|12121999013|24021099003|5072599009|261223233016899003|23021999003|40105399003|10035399007|440099028|3412199025;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?UkVySTZmY1dTVy91VnprdVNIcjBYaEYyNHdNcG5jNXNTRk90eHZGT3d0QzdT?=
 =?utf-8?B?YnNMUkpjUE5Bc1JaUlkwaTNtU3VLMEIwSG1LSXpOMXV6bVdDNnFsSG55Z2Fj?=
 =?utf-8?B?SWt6ejlLcnJoSjFPR1ZOOXJ3dTlkbnp2bkNwMTZVQm5VUmtwaXpiNHA1YVho?=
 =?utf-8?B?YkFBZkNNSmxSQWhtTUhGakVsRkZNWTJtbVM2NWlmcmxOWERRd05xRSs4Qkl3?=
 =?utf-8?B?NWhGRzIvZS9WV2wzTmhNVk5SMnhBWXRiT2hjSEx2akNRUzhJcWdFaUFjSThR?=
 =?utf-8?B?VjN2Nk5VUHNEZng0ZWxldFZBTWhJUk5lUFN1eHBJMGRPV1F5MTQrampzMUxX?=
 =?utf-8?B?Qkpaci9NV3BYYTlwMkJ6a1hORnZxVDA0ODdTK09JTjdKalQ1MlJYNlhlOStB?=
 =?utf-8?B?RHhoSXdRZnF5NjNHSzNSV1dGNUhoZFhvUkI5OTRsUTluZTI5RWJaall6YXB3?=
 =?utf-8?B?dGpub3l1cC9rOFV5bnBUb0Z3VlRobTZpaXlPdlloY2dwV3hoS2ZsNW1zTFB0?=
 =?utf-8?B?ZUNhWEJpZU1yR2w3d3NmZTZ2VGl6S3EyV2pITWFDZTVlLzZMcWRHZ2VXMzhj?=
 =?utf-8?B?OXBVOFJCNFB2L2w2VDQ4TVN3dUJBb0tmWGVSS2lKdGt4T0FzZ3BVTjR3VW5F?=
 =?utf-8?B?SVdFTTh5S08vTlA0b3JqR1RLampQWWlxKzErak5XVzhBZFJ3K29sNnFTeEJ3?=
 =?utf-8?B?Z0p2UWNZN1NyVEU0OWpMaG1GNUhkVmVBcEptYmhqT3QrS1BiYUlGdUY1QUlU?=
 =?utf-8?B?SjlPWStRSFdSUHFyNWlmR2dUOFR2SDd2bytWMVNCUlBqNGhUbmhzZkxzajVw?=
 =?utf-8?B?bzVxSVYrNlZLQm5JNDgxV3M4WGZkcU11b1h0MnBoVnc3TWRUc2h5MWo5d2Vo?=
 =?utf-8?B?V3RDMnhxY1FLeXhrSDlVOFQ2WkJOZW95MzRPN3M5OE9HZEdZSGRxN3NmSW4y?=
 =?utf-8?B?N2NoYWc1SzdzdGtFeXQzRC9QajcrTjNSaDU5dUVjUEJ5d2h0RkpJRnNoSkor?=
 =?utf-8?B?di9sWlU1U1FFTkUrcEhYY1NTY01VS2ltZkFhUEFNL3NPZ25MQllCaC8vNUxy?=
 =?utf-8?B?VlB0M2VIbVJQRk1RRXQ2VmhwQ21PZnlEK0FZWjdOOGhvKzdlVXNUVVpaMlN5?=
 =?utf-8?B?RWNoempHeEU5TDNBaGVBNFhXaDFZdUZSREEzVDF0MW1HaW9qd1hKcGtOVzlo?=
 =?utf-8?B?emFLZDFVRVJUQzlQQlBic3BaOFB5L1VmTUx0ajltNnFYelNYQXE4SXF0UEND?=
 =?utf-8?B?V1R0bllOeE5hYUZuZE5WZHdqZVU4TkVKcVgxUnNtWGsrMk55Z0ZJcjVEM3Qy?=
 =?utf-8?B?VDUreHloRjdPQUhZdVFveC9DQnl1N3BNa1pNY3ZqQmViMHF1OFNOR1BlK2J0?=
 =?utf-8?B?dy9DNmFWdUgrOGZkWVcwWmM4NlJCR1FXYlhwbkVGYVBEdnBMbnRGc2IrRUVH?=
 =?utf-8?B?SjlzcE5RRkErclhaYXJFYUlQUkJjOTc1MlhaQlZRPT0=?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SVh2NlZ1ejB5anBlWlEzMGUrcEtKSEVST0dCNDNhbjdCTWt5MUJhSDhtcUFh?=
 =?utf-8?B?Q3prSEdxeURCMVNHbmtTbkJubzFkdUlya3o0Znc3cFJoVFErd05BRkVDaVhn?=
 =?utf-8?B?Z0dYRHhDTkNSVCtabUNvaXEvQ2dIV0JnTXVISW1IOVYzc3FwWlZOKzIxc2VD?=
 =?utf-8?B?TERVVENseTc4Vk1iZDdkcW1Gd29lc1JLcVM0eGtPaDgyQ3kzTnlMakVobnQx?=
 =?utf-8?B?a2JuR3Q2cG1WYXgrcFVQZDFQREhOdmlMUklUSnhuc1hMU3NIQmx0dk9FaEhS?=
 =?utf-8?B?NVlQUDV0aUZKajRSdU5ST3RqSyswR3FOVlJNanNhOUlERm13RnpDM2V1QWtS?=
 =?utf-8?B?YXQ0emw1ZDlOdUZVeUhpYlBRV3QyWFc2enUydGVETkE1anNqWHo3K1QvZUFS?=
 =?utf-8?B?MGg1UnZOak1XeVo5RTJRZENsM0xmSXFSY1RBaGtkTVMrbFE5N3FmTVZLWHZE?=
 =?utf-8?B?eDRJbG5SZ09tVGhWT3p3clBkTnBtSC80MmttOWc1VklGdHJ2Z2o1UWZCS1Zl?=
 =?utf-8?B?MlhJZG5Dd0VZRTVzemxCckxmYjl5Z2hEQ0pFQmlva1NvR1Z0ZUxrRkl4dlht?=
 =?utf-8?B?Qi8wMDRoNkhyVHd3UEVzaUNZaXBYNGE5aGxHUzEzei9oOHBSZE1BZFVhRVgr?=
 =?utf-8?B?K2VCdjRXL3Z0RDJrQUNnQWRmK3FEUVFhWXBHd2Q3azZ4bWJRUjJyODZpeUFv?=
 =?utf-8?B?eDB6VVdCdE5HUDQrSVZBNGNEK2R4ekJISExYVzU2MjhZemw5alZiUXFIWkp0?=
 =?utf-8?B?UXM2bHV6YzlreDdkOS9TNEk0YXlaSU94Qkl3Y1BoeWtHdU52NDZndE1sSEJt?=
 =?utf-8?B?bmRuZit5S2lNM05BRVl2MFRlazVWQ29lZnN4aTczUTR2RjNvN0NHTWxOeUdZ?=
 =?utf-8?B?RnBRWFZZSUNrZHJsT0RQekZQUFppVjRFUy9JMkpXVFEwRWd1VEs3QUJCUW1P?=
 =?utf-8?B?Y0hraUhYYXdBY3ZGd09mN2hpNW1wdE1qaVJHeStSbEg4TklONG16WTJ0U3Vz?=
 =?utf-8?B?a1NCR3VyUHVHaU8wNm9wc3kxelNXckZoOTFIVnJUUFErcnZnZ0J4TGM0MVNG?=
 =?utf-8?B?ZG9zc2FJby9kTWpETE00RGdDNWhHZk15OU50ZjVBZVVIZjVhWE5kMHp6YUt3?=
 =?utf-8?B?cnhJMHJrUHhHb3lkYnpSUDZaZ1Z1REtkSnp0R29BUEJ6NHlXUVozbUQzNnRy?=
 =?utf-8?B?N0lzMVRQRXZ0UEd4alQrRVdvVFRmS0o2OWJvUHFQTGRiVDEvNzNBVGs1b1FK?=
 =?utf-8?B?OXRzMWF3SWNzaElyN29GNGhYV094eUNTVDZHUW9oYWNDMkFXMTQzTFg1ZXVI?=
 =?utf-8?B?b2JJeTRxNlBrVTRwaXhoNGlSMWxUMUZ0UFdZdW5VM1EybjVkekdZYWNNTTdB?=
 =?utf-8?B?UHpTNUZXUGlRREJvZ3RWTzVDN3NGK2dvVUdYNUw0WTJ3NjA2K3RGQWs2enJM?=
 =?utf-8?B?SWVoTDdOMkkrRDA1UWZjbFJWaUxXVVhpYjUzMThPQTZNc3R0MG9OTklacHY3?=
 =?utf-8?B?bXpSWFhUci9TSzBtRE5BSzlhVVN5ZHNydHo0WGxGVnNBNlpoZXRSVjdGSlhs?=
 =?utf-8?B?bURjd2RwMlZBMjhQbXZ4YXE4Z0o1T2hHdmVvYmdHYThtOTU0bU9GN2ROaXhY?=
 =?utf-8?B?eS9ZMGdNSCsvUnd6QTdxZ0hYYUZncnhTOGI0d200eTJGZjZCZ0NwQ2hDSDY0?=
 =?utf-8?B?SFhOaWJSQ3RWMlN3a2xYalZFTGtaTFFvbHUzQ3hiSHFXbGpRYWNZL1lYOWZP?=
 =?utf-8?B?MzNlVzFQZ2dhNHFaM2trdHY2Y0J2STROemZOY3QyRTJRVjQ3a3JocHNHV2xP?=
 =?utf-8?B?eGloeVpmbVJLeFgvSTIzY1JNNnhEaU9zQ213aUVlRDNMcmFudEV2dkgzWks1?=
 =?utf-8?Q?gBUMLdMKfwX+R?=
X-OriginatorOrg: sct-15-20-9343-9-msonline-outlook-c6799.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 1b66b021-dffc-470c-8532-08df64ed8886
X-MS-Exchange-CrossTenant-AuthSource: CO6PR05MB7793.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 14:19:07.7454 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR05MB7815
X-Mailman-Approved-At: Mon, 28 Dec 2026 17:28:12 +0000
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks Dima,

I tested your patch (v2, instead of mine) on my I225-V, and it worked as 
you described. On a 10/100/1000 port, it keeps 100M disabled in suspend, 
and on a 100/1000/2500 port, it allows 100M. Magic packets woke the 
machine from S3 on both ports, and from S5 on the 100/1000/2500 port.

One correction: I only have an I225-V. The I226-V result was from 
another user with that hardware, in the Bazzite report I linked.

Appreciate the quick turnaround on this,
Andy

On 12/28/26 1:27 AM, Ruinskiy, Dima wrote:
> On 24/12/2026 17:10, Andy Staples wrote:
>> Hi Michael, Dima,
>>
>> I hit the same problem on an I225-V, also with a link partner that 
>> does not
>> link at 10 Mbps. Allowing 100 Mbps in D3 fixes it here.
>>
>> Hardware and software:
>> - Board: ASUS ROG STRIX X670E-E GAMING WIFI, BIOS 4003
>> - NIC: Intel I225-V [8086:15f3] rev 03, subsystem 1043:87d2
>> - NVM: 1082:8770
>> - Kernel: 7.4.0 (CachyOS, igc source identical to mainline v7.4)
>> - Link partner: 10G/multi-gig port of a NETGEAR GS110EMX, 2500 Mbps 
>> link.
>>    Netgear lists that port as 100M/1G/2.5G/5G/10G, without 10M.
>>
>> With the stock driver:
>> - ethtool shows "Wake-on: g", ErP is disabled and PCIe wake is 
>> enabled in
>>    the BIOS.
>> - In S3 the port LEDs are off and a magic packet does not wake the 
>> machine.
>>    A capture while awake shows that the packet arrives.
>> - With only 10baseT/Full advertised (ethtool -s eno1 advertise 0x002),
>>    there is no link after 15 seconds.
>>
>> I then built igc with the attached change, which clears only 
>> DIS_100_D3 when
>> magic packet wake is armed. A debug print in __igc_shutdown() and one in
>> __igc_resume() showed:
>>
>>    PHPM before 0x00045288, after 0x00045088
>>    WUS on resume 0x00000002
>>
>> With this change the machine wakes from both S3 and S5 with a magic 
>> packet,
>> and the link comes back at 2500 Mbps.
>>
>> What I have not tested: a link partner that supports 10 Mbps, S5 wake 
>> with
>> the stock driver, and the actual link speed during sleep.
>>
>> The same change was reported to work on an I226-V:
>> https://github.com/ublue-os/bazzite/issues/6270 
>>
>>
>> Is a driver fix for this still planned? I can test patches on this 
>> I225-V.
>>
>> An AI assistant (Claude) helped me analyze this, write the change and 
>> draft
>> this email. I ran the tests on my machine myself. The attached diff 
>> is what
>> I'm running now.
>>
>> Thanks,
>> Andy
>
>
> Hi Andy,
> Thank you for looking into this and for confirming the fix both on 
> I225 and I226.
>
> There are two ways to approach this. One is to always allow 100M in 
> low-power (your patch). This is sometimes frowned upon by users whose 
> configuration does support 10M, and they prefer 10M as in some 
> scenarios it consumes less power than 100M.
>
> The other possibility is to check the actual link capabilities during 
> suspend, and configure PHPM to disable or enable 100M in D3, based on 
> whether the link partner supports it.
>
> I'm attaching a patch where I attempted to implement option #2. Could 
> you please let me know if your issue is resolved with this patch as 
> well? (instead, not in addition to your patch)
>
> In our local testing it behaved as expected both with partners capable 
> of 10Mbps and those that only do 100Mbps, but it is always good to 
> check on more configurations.
>
> --Dima
