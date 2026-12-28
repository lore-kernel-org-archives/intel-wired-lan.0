Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BBB606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon, 28 Dec 2026 17:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dsc33UKU;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=mdUAeO8x
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 707C78085C;
	Mon, 28 Dec 2026 17:28:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EzX9_lpp4WfL; Mon, 28 Dec 2026 17:28:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D38FB8085F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798478894;
	b=AEvfyBpeswhzqXTadpgP6e4+ce0qL8SFb9fNix4IveHJ5lG8aLvjGF5WR/idZy+lMHTH
	 bo5D5ni6D40B6NIlYj1stWUAGddaC4zWBMYfThPYZVhZ5HteYtFFw87/X7N7Pp23M8sxe
	 1XZW+KU/dYNQb32CiiXZS/pyGztRHTJ7tqe7uRfUa0IQTm+TAvVy/ek89WIhy7h4ZCPZd
	 yGM7zKK8twu0cTaXoZ/6OwxllMMTwoXueAVldKV92d0Ut8y6MRsBz0AcY8RQAOuKagUN1
	 1TyECK0jEC0AkssMvBb/bEw/Db7E9gJnOMF3ejrkb5QupcH2y/LX81S6Lkps2yIso8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798478894;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:DKIM-Signature:Received:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qv96egcWj0Aw4zj8C+wEPmvF0Acgn9si79tE3ta76so=;
	b=cNMGHk/pYDvPS4bMVnFMZafC/yLkAbtdAkuX69bKtcJvgQlFjkCiqqHe70yzB7XqxIHy
	 eP4VcJC9BiTAPalbgx8bn+C9CIDxCuqSQMXetXNnO5SsF8a3kIryVqIeRYr/LW3ZwLqAz
	 eVz8yvNkm/cqoUeGYdAB8PI9EDhSnmL9pbJNO9R3dSIgAqfDeLi1MrNL52b/SHGah5pzx
	 QPl6k2q2tapbzvUz+apgL+5dgnCvEIS0np4+OR5SAR0F28Z9bHQCFKzZa+8eMI5hyhp76
	 06NsQJAZkM4RX46xpktpowdzL70SSz5an3erFnCFD0bBVHtpH3VhXLHXhUA7A2FA8Lw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798478894;
	bh=qv96egcWj0Aw4zj8C+wEPmvF0Acgn9si79tE3ta76so=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dsc33UKUNN5awdKmZlsArh3221XxzdMlqa8FcReDFbqOaSbGxPBwkFSC+6VulLv+1
	 31Q4c8+2gqJ5yPD/O16ypc3k9lU6J8uwh2HNX8DeKeLj+fbSY6k4aj0R5ym+bagGDP
	 20o4Q2uT7W937j4TEixDGJVbyyJZX7kck/m1rnFHv6Z0BpC+VejOmCUsjj64M/Vb78
	 9kDduesULMjixUrwwStp40CMzDSlCrgPN61P+oer9t2HwqqfJtRE27uhEtyhQoXPrI
	 aH2baVYyCKk243ayXlRXlXP+ofNz4vm5rZ/528qqWPjNkyPPjF2vTZB0e0gw2YmKee
	 7B5+oJ7opAYRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D38FB8085F;
	Mon, 28 Dec 2026 17:28:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C765743
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 16:53:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B9433605FD
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 16:53:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dm_lzMzqDmum for <intel-wired-lan@lists.osuosl.org>;
 Mon, 28 Dec 2026 16:53:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D904A605D6
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=67.231.153.30
X-Greylist: delayed 108 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 28 Dec 2026 16:53:32 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256
 header.s=pps82601-s2048-2026-q3 header.b=mdUAeO8x
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=67.231.153.30;
 helo=mx0a-00082601.pphosted.com;
 envelope-from=prvs=1822872943=alexanderduyck@meta.com; receiver=<UNKNOWN> 
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com
 [67.231.153.30])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D904A605D6
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 16:53:32 +0000 (UTC)
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
 by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BSFmjEj1569944
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 08:51:42 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
 :content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=pps82601-s2048-2026-q3; bh=qv96egcWj0A
 w4zj8C+wEPmvF0Acgn9si79tE3ta76so=; b=mdUAeO8xbigCJQMipoCwicFFbQz
 0zAjyevpATsDCctTcXI1mWVLAjr2L96/PAQXJIuXFenOk4wVJsAStvMPoEqJLmrF
 tITMVnuaCqXjLoHIVWTk73BfjKUNh0YWhswtPr4mhfWD2I7s5zMYqNiHwz4XqOAj
 ftXGiq+CMaWA91BpSfdyeqNMmtIJqeBfA3O3OUY+TQOScWrY+vHerPnOxHGuZqsY
 Pa+uhDTn6e4pYr9Mhf4kmjQZEnH4vWO3BqQzb06hC8xJEbGzdE4/cvXOVvyAMkJt
 8Vsw4jZCDL7KMLdTdDelyT3QCZmjHowOAcsuD2shWr076zPrnLH2OxIy/8g==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com
 [209.85.167.198])
 by m0089730.ppops.net (PPS) with ESMTPS id 4jt9xr1m65-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 08:51:42 -0800 (PST)
Received: by mail-oi1-f198.google.com with SMTP id
 5614622812f47-58eb4c180c0so1809346b6e.2
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 08:51:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798476702; x=1799081502;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=qv96egcWj0Aw4zj8C+wEPmvF0Acgn9si79tE3ta76so=;
 b=HMOdUqgEf5s9WKpdgsTRTjkVsfu48XqPSHVnl4KRUpscTmnW/1Rau4PKt9tfTytLnr
 sJfT+9G1mgnSadssJXNgAvpOSPyMLZkbkBAPOcoJN2sJW8A0W1iwUh/03b/IQCDMASaZ
 /ba3KRvH/eh7aWZYMb/RFHU+x12ABHQvTvDc2F3DUpqF9TO2Mk0vN5ry5dCJNjUJtJkj
 uGHSlkGMbVU0MKGrkBLWWyI2gaDg7LoXD5rrfF0A69K35FakSSQgVt6Vvy9cTnJoLKXp
 SFXm8+VINhZlyLY7Elj0X9xoibJYK8Muidj+dSe9wzfbD5v0PLDp0Pslv+c2RBSUGRWd
 JtdQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE96uQlukPUFO0eZ5NKmhDp4nc7mbE8x/fEvrlVktf+MixmTJZMVYPB0WFrRvBUBy55WxxxYMUogFzbFrVg0eo=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEIkXyIqiejEhSJwLLV37ZvY+b7Lq/x0jI/Dy0s1N8rDr7c3qDx
 aOml4fUOmeUgn2+vM3PpAdZ1nyzUI7d/omY9C7KqJqn+kYthgFXzDsAHW42oK7zu2ThZ0m65yEE
 ihthhxsrfB0lZjOF1AydGg1t+7b8XvQwu7WzGQu2UBM5e908Dd3L0KsBK8Sw22T4a9Qn2d0hb52
 CITLRIX5jE2Q/GfLdzCbPBmNmdKHIp0//VnRm1rtXihCJ7
X-Gm-Gg: AZFdTZdYZ09IOjg7ucSkYWGCTbE5NmiFpZiQUewH+lnJ9DknZfWky9Ulsh7FMeC5TfH
 eTjJRttvaQLd6HlB4LlwJfDkfPvbvKfz4+waKaBR2WdPJ4NQdHMupYzc/W2OkT4upCY8duU8vmy
 KH+fygk757YPZVANoEGg+GUEms8aLWuCiAdBlCd/SFQBVh08UXaQosNyjOYMzo16Rddg==
X-Received: by 2002:a05:6808:bce:b0:4e5:2f2e:45b4 with SMTP id
 5614622812f47-5899d8b0da1mr14897631b6e.21.1798476701978; 
 Mon, 28 Dec 2026 08:51:41 -0800 (PST)
X-Received: by 2002:a05:6808:bce:b0:4e5:2f2e:45b4 with SMTP id
 5614622812f47-5899d8b0da1mr14897602b6e.21.1798476701533; Mon, 28 Dec 2026
 08:51:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227035219.91079-1-danishkhateeb03@gmail.com>
In-Reply-To: <20261227035219.91079-1-danishkhateeb03@gmail.com>
From: Alexander Duyck <alexanderduyck@meta.com>
Date: Mon, 28 Dec 2026 08:51:29 -0800
X-Gm-Features: Aa3M54pTd-AXPby1RVoIFj0emBmB8Km1CMAbo3oeL7lBNnd4qL9nLYSK9CYSZgk
Message-ID: <CAOqJK27NQgtqEBTMQ2VXrhQbvSd81vt3GonJU-t8wNMY-qyJGA@mail.gmail.com>
Subject: Re: [PATCH net v3] udp: gso: Fix checksums of tunneled GSO_PARTIAL
 packets
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Willem de Bruijn <willemb@google.com>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Gal Pressman <gal@nvidia.com>,
 Alice Mikityanska <alice.kernel@fastmail.im>,
 Alexander Duyck <alexanderduyck@fb.com>,
 Daniel Zahka <daniel.zahka@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, Phan Son <sonunix@gmail.com>,
 kernel-team@meta.com, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2NSBTYWx0ZWRfX6KUTpl6Mzk4A
 tsvi8VwSRR1egUMN3dbSVaMTE6NSHYNauMMDEWUDt171OqxxWq4JtTiQmcUs97Nl1Pv6uVJePGi
 WYYfjevo0sdV54hipRIBA0m5K+0k6+k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2NSBTYWx0ZWRfX6pjwb7a67Rlw
 sNCz2Z6RSlI5i+38OBkmQkiHU6MQMdeleiKJBGz3V7XorGY3+HKpaPSLT96mGoG7AayWTyeW41A
 VNA/A+q7EeTCoXRrR0zP76+EYeqUy3NjFBm2AZXHcAAddJG679niBxJcVC2H8jWztXdOXKV9J88
 MGf+KqPd6tZ7Gh+DUTPino/g+JilyE8UiNDo4bv2uBsrXnqjyY6fJD/LkV7IKmj0WjGvSyqrTEB
 QqEvyxFKWbE8FXab7fIzlNNaUFHEoKbm60WCHKhp9mfbIxi0hpMICfi7MYQEp4Hocn9racg/i6x
 u7jc9+d9DAxi1xQNT4+0dPD1OVhjGrnQOybumx14d0HFpcl2sPvNv17TdA0M3URocwGQ+252Epr
 MEMjiLL1rPkponY/rFdF39Ftoyf5LDgkcHnv8SevzIU4oly9cIXTemHPZ8Eu6CIpUDI/DSi3Xvy
 R/+81JaKMxdW5W7Q3gQ==
X-Proofpoint-ORIG-GUID: GyQyb5d18yIao0gvQVpeAEwo4pNjVtv8
X-Proofpoint-GUID: GyQyb5d18yIao0gvQVpeAEwo4pNjVtv8
X-Authority-Analysis: v=2.4 cv=HMhWhYtv c=1 sm=1 tr=0 ts=6b32939e cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=855S8uPTkML1Oy45N9_h:22
 a=FOH2dFAWAAAA:8 a=ZdOJq5TVHUfLlYI95PwA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 09:22 +0530, Danish Khateeb wrote:
> Only GSO_PARTIAL needs uh->len to be one segment, so go back to the full
> length for other GSO skbs. mpnic relies on the changed checksum, so
> adjust it too.

The mpnic change matches what the device expects. Its segmentation
engine wants the L4 checksum seeded without the length, as for TCP,
and with this patch the seed covers the whole skb, so the driver has
to take out the whole L4 length. fbnic already does that for UDP, so
it needs no change. It is the driver that currently sends the bad
inner checksum.

I ran this in QEMU, with the mpnic and fbnic device models, on
mainline a79543c10b20 with and without the patch, and checked the
checksums in a capture of the NIC wire. The traffic was UDP GSO with
inner IPv6 over VXLAN with and without the outer checksum, over
GENEVE (mpnic only), and without a tunnel.

- mpnic: every inner and outer checksum is correct with and without
  the patch, since the driver and the stack change together.
- fbnic: without the patch every full-size inner segment has a bad
  checksum and only the short last segment is good. With the patch
  all of them are good.

> - csum_replace_by_diff(&udph->check, (__force __wsum)udph->len);
> + csum_replace_by_diff(&udph->check, (__force __wsum)payload_len);

On the Sashiko point about padding: it can happen, but only for a GSO
skb shorter than 60 bytes that never went through
mpnic_features_check(), such as the last skb from a frag_list split.
mpnic_xmit_frame_ring() pads it, and the device then sends the
padding as payload, so that skb is already wrong before this patch.
That is a separate driver problem, and fbnic has it too. We will fix
it in both drivers separately, so it should not hold this patch up.

For the mpnic and fbnic parts:

Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>
