Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7471606A331
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 19:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=zqSIqlqT;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UrzYuqUt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 766646068B;
	Fri, 18 Dec 2026 19:15:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2apNvcTDqoLM; Fri, 18 Dec 2026 19:15:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CC892606B3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797621355;
	b=sxahf93Tx4dTz0MYsM7L2i4A+mLTxwfKBd3tZ/JnkDMLH3ElHaG+htBDk4/5RY0uPyr1
	 0PUWtKUgdBgH+0S1TJqfc9kYGaMU99AhM72PJBPHjZ0oPQ1S7wYDnwyP4m+EkRbz39yQC
	 8JmUd1OVTImThnXY87Ta0kOCGz54V4ZHL3+t/yWRwe0zfo+IwBUEXc1eo9iRMRXLx6Vv2
	 RjVGKoFhpt/PQL9dgcxJ6dskN+n1lklyMbup2kCQW3ARmNntm1yEIQYbOAbbzkl1k+FaS
	 B0a8Mh9203qxwz6Ot4fQE7BQv657CyVHoiWxhzP9P6n6n2VzkDUeXAVVDKYZ7Ft+01g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797621355;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
	b=siTdMkEi+0T9JFKNHNF9ftcK+tZX8YIoLFDrU0yQksI+CS68hx2cVn/kmtldVy6YYWe7
	 ZwBcfN2TeNihVAh1QIHkCtZgO+Vwa8g6S5agHwvE2AF3jYL5JrgjCtGGL1Z4mQkZ5ciHU
	 2jBg9PsMrUsV1m9XwPWFwN35TAC5mPVqcTBVwWW+piE/QTxvrPDO8UpYd2UCQKdM8qdii
	 LNZlxYhsArfN3y84WKA2WTxkDWJ5I7wBJzTZdN63+r0TrHSyO/XLtCQ8slFLma6bw7x8y
	 +xHbeXSKujuD9ymHaLXz6dMp/9Xw3/ns3JnE4aiSkMMM06LLOxh2oSN/2qM8G/zd8sA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797621355;
	bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zqSIqlqTq6zMwUNBXnCaj54FMDCkMyLiO391YGy49JBr+DE/hMWChDiZtWcLOXVr1
	 p3PZkrz/dcLBSY5TObCE5nMSBYLXX4wEuOdsmZf5rSHtOyoKuVI2cSjvyxS9oLZgu+
	 WQlGmyQhj8l6MmXgw+/j94daD2j8j9+bU6kfTGJB6RJsWXe49lH8ZFudZEje6/vidg
	 ciREVA9CfFQVC9dXIYUJqMiN3BOz+StaGBjAdExhJ7iGkMY58LU8XATHcOTqMlpem+
	 kVWR/m6jmWO2ULnc95snaBKSk4UysKKltSDZd1qxZsQr5Qm1VYGvE1an4t5tH5uSLB
	 ZtcI6ZSFlgirA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC892606B3;
	Fri, 18 Dec 2026 19:15:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 88456364
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 17:49:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7A08640128
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 17:49:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QlTaPBe6GgUZ for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 17:49:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4DE4F40097
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=205.220.168.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=205.220.168.131;
 helo=mx0a-0031df01.pphosted.com; envelope-from=jeff.hugo@oss.qualcomm.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=oss.qualcomm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com
 header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1
 header.b=HLAxnLJO; dkim=pass (2048-bit key,
 unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com
 header.a=rsa-sha256 header.s=google header.b=UrzYuqUt
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4DE4F40097
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 17:49:37 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIFtvhD115766
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 17:49:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
 DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
 J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
 +LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
 HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
 SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
 I/NwdQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyeaan5e-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 17:49:36 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38a489564e1so2300343eec.0
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 09:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
 b=UrzYuqUtUnKHEWvJ9HbI9tDyYyKmC/hDfUOh75/6TlI3qwsJs1oR9glk0nrpwwjEWF
 ku+vNckAHKaL0fb460wGuH5fp6pw15vKOIOXA+LWquo9WIYFecv1m0k6G+Ymmv61BVaw
 3WrSwjJJbKeyjl3D5XXAtMccm1anINHfqDt7L3klUkQgT+IrTvYhXdF7aMjToddO56ub
 EslMPpjhzbOvuXuyuAPrNaiZvM0HNrOFhISdR+a20MUBAWPy/7HbBEANwtMwh4jM6PEC
 WxM5gFeohVlQBZx0cCBWGW5hrtdalc/ckT/FZYtmPnokxegsHRVuUyAGnZNIUdyg4G1v
 dzdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797616176; x=1798220976;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
 b=BrC1A1DvhBJsTVvBoj8tbAlaAX9ootpbdinhfpStCpUbBe4LcA05Ec21lLx23YSYXh
 mgYa9KH2dBJC0qN33Ybf7nDpMbnd7H/op0b05zbNkDp6t6q1BSZdYipSW3CEjGoKrlSK
 p7lnKVTxSEzLsCfM3pmiq52b3W+gdebkgW1/RRh/DTZn0IstFIUlw/bBhVVWoL3Toge4
 nUEUuxZz0w8KLuSSlodXoSb/KO9w9H2MZCXUhxgmoFIrpisMN+I4yYhQvAdlkxXOx3wI
 tJZpf1ReuMpcU8Y98IBJR8sZ9cnx6DoYZyN/LLiyfbNH5ZR3iouHfztHmvWZdhWJpEof
 uG7A==
X-Forwarded-Encrypted: i=1;
 AL+hErFqHkPsHTYkWprLfL26k3Yfg3F0ONS3W5QvgmsNGD4nUHxfDTAMzqWJsk0u1hkvmFMW6hVFQ0+LPcARAFOXXzs=@lists.osuosl.org
X-Gm-Message-State: AB4q+uE9nPHia1oVKh88S4Wf+5SG+1Lq1ijNEX2+IEmTkvg5ZPvkV7Ek
 MSNlhudRYO43tELni/HC3wEfLMfBGtMYBq0DIcN0yFgciqiZQZ/WRQ72d9BLEpoL+2Ur1RLTSOE
 wWcBKwEayzfjwk7ZG5SsxLdcILgBYvicWDNsVhSmGbRJ+8YFQgsQnLgI+GvMcJuoQ5w9hC6xS
X-Gm-Gg: AZFdTZdwq7wo7U9Y3UBFOAPQMSsZN/NbapRKTfKc9dh2mY3hSOvuZryB4TyhHm+jOtA
 69P5VsZm9NBvWWOmq28VcCuMtJE4L//HopnETudBhv5kWxmnVirVYWGoUvnEtJOTiiDJx9YUHS4
 N8JVl2zUuNM1vlSeYMGsl9+gI5dExo5HiUsvccqza9+F3PUFCzfcLXlx8MWdiVHWgnEw+WXutxr
 2vtSIz8PAWPOMsORx7s6zb+b8ijdNLfX1v8pJXQ4QVL+m0nEnTF7u2CpSAwxPde169DdLvVTykw
 +JGcBtLV2cv+yVVcLWxa+kb5OiaDwEOK3v4zAjFTVnSJW1R5rMuA+Sq8mkX75z0jojaJ8nfoJQl
 xOfYcMnRe6r980vsavF+j8svouAPzpk+xonEB5lPszXnHMRyoOrDzdK8YuTslYY3xtalfRGSSqd
 8cgrRRWy+gmz/hDVfJrSCofCipx8UTeltyiQ==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id
 5a478bee46e88-38a72650d55mr8010669eec.28.1797616175949; 
 Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id
 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314; 
 Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net, 
 jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
 vishal.l.verma@intel.com, djbw@kernel.org,
 karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 ogabbay@kernel.org, yangxingui@huawei.com,
 James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com, 
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
 linux-crypto@vger.kernel.org, qat-linux@intel.com,
 dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
 linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
 kvm@vger.kernel.org, virtualization@lists.linux.dev,
 intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
 kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX5BNNZlCM1Zo2
 QZ4pjs14ZMmgBE3ihGH4+Aq4FVHXrJPDqstwqQQEv8sBFQbbO18/klqIxzhWI0jzMSOI5s62vNq
 6RX+N8O6Dppk43MKfjTqnL2lq0yKUscM8XGW0gxbZckHYWm0Dw5KTChdhXU4enMwzP1Gc5eOBSQ
 11kk0VcU1aS9nuAq2dP033W+sG57OmecPbif7//Vv35rRXy1lC+hqpX9xf5L9+lzfx74bnWe3eN
 JNOO/T6jZU9Lqw9Vgpx8T5NL4tEs9bfoKAicUrLVV2TvrK7snMYgtj3VIckCNtXmISB1ipNwWg+
 bLL9m6a/qL6KX6jXVFAuYjQm7Xpb4APMHFmfyrWClwkHb/M5m/OckTB3ziw0+tk2vvlF3z8wxFJ
 OK1eSf7UGAnmwewHbxNFK+TZLHivLWtgoObiCskI+aflTnnzEJS/xedKPVbn0URP4B1Y5/ve2w/
 Q4VX4X3MlOJIbmvlYIg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b257230 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: 4w8_jK92m46jmMhrXMwwv9kIywEbLWKT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX3kvcvYQETrYn
 D+mASTMZg6CiJWuGSVtFoc/5No4c2MdaRCJCD3CdIAOKHhTQV0CJd1Arl+hMS2x5bsPBatr3sAk
 fu7am07m3UamvJf0nm4rlgPo3i7NBKI=
X-Proofpoint-GUID: 4w8_jK92m46jmMhrXMwwv9kIywEbLWKT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1011 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180070
X-Mailman-Approved-At: Fri, 18 Dec 2026 19:15:54 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff


