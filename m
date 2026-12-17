Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3AB5606A32E
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 10:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=L5DrHR3r;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DavDHL8a
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B738E60627;
	Thu, 17 Dec 2026 10:17:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YeTFBtAsd4Dh; Thu, 17 Dec 2026 10:17:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 06D6360670
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797502667;
	b=GuLwgEhAtAsvG/LGaUJUWcEmepcEQvUw1bH/0r7x3gvTpvAikKyGo9CUWnrr8cZVFCkM
	 VkPw6cmIGe0anKuxMo+L+TV96P/wqkqKXK6AtgINQMxMxPH9mhXo+lBdaNifTYTQT6HRT
	 bI/fquErxr1er5kRRjGmnNzGrqieWZsSe6YFWz75grnxBYd7Aq/ztlLSiaqMseKMM1gst
	 HtBfjxXOZgrB4LmhJOG0aC/k/sPRQldVWJaUiSj5wPXjHO8xGL4JtKDk2Kgs76hGeDxG7
	 SmgnW/koUhU6LuS27P5VmsFK2q4KcneiKM90bst4YsJ3xGKzotdmleYKgUBURkGM3LQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797502667;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
	b=kqgHkPpmLr/sn/q04LbqNjXwoVLtcxaXM+p+TRbS7V7v71ZHP/pqvzPYOa2O0kfu03zD
	 5AagqiZc9He+aLGb4hchfDX8/C3xQtRXYFl0ZWoG3tFW2k+GFrC1b9ahoW6+jEDWBmf3J
	 h0xCH/JUHC0Ylgab58J75QWddkxfWku/L0Yy8InhYaB5/mWnJrPEJZlXxNKSbZzva9bAO
	 cuBYmFBusdcbtP5Wb4+tN95T81cwiYWVoTxfihzdryDFLBF0Z9GUSk5GUh0ovw5y68BNp
	 ZPPwIJI/I4KcJS7oJLcgHz54CW1/n7GoI01hs9scfrrgjqej1h2H2bOjbbBD//UCUnA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797502667;
	bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=L5DrHR3r+i7x2IwmpITF/tAxlKAm29kS20pe0muUjLMYP6lfm8D62x4eP8qjNKnrh
	 +IV7kaqIKbCSjCAmriw5huECdpkXa7cF/nKLzqZbRYTLLRzM0S+e1nrqYxz1dVIvMC
	 zAK6L3MYxbrjLr34rkRn5AYU8octe0bvLriWMgK58cbY7a2kUOI5dJn+wBqm23p4d0
	 waZZjGzjtRQJumQxeP96g3tFn4vk6b5OfuGDNZCNP+3AMeSraYmp3ud+Fbm/U5raxo
	 PSFyQYxXBXsq9VOVViMExizXV4QF/1XOP2uNZy40zwfEGzDubMCXfXgUAtT1HOFEai
	 RKcxTLJon6ZvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 06D6360670;
	Thu, 17 Dec 2026 10:17:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E6220111
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:17:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D7BFB40F81
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:17:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7ysQepnT4lGt for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 10:17:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EA69140F7A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=error27@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=DavDHL8a
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EA69140F7A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:17:43 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4ebe34a780dso318149f8f.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 02:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797502661; x=1798107461; darn=lists.osuosl.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
 b=DavDHL8avj+g5LXZrYwxMF71DtvevV75DzguToI/fpCM0YaV8cPYORBorkuSt4hGcH
 EpAydk0XVsleSSBATqHRadRuJ4GVyXSsFhjlYH/8aT9Wn/BfJFBlaYCR+JBOtwR0CxFq
 VkchzIlitysQBCrU8lpCriMZ/RMm3So3+f74miTrLTxWuJ8UdHDoow5lkElTP/2EDDSN
 k1bQE96/0JysxaJjMKb9LF+OduZCNA0Gd0MhxZyhst7Ydzx+pOQw+jM/ZrUuLd+5Df0K
 nQe8X+B+oquRfXZsrR6hb9bwITv1Io6FsWQ6HEzK7EmvffECtCRlb+/R3m6rDzFQCUPf
 hfdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502661; x=1798107461;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
 b=CFdoGiM1p70a9zva6hHS2cmQq4YBrbIW0a1u67UJ+VWhneOHdvdaZL8Dd9oZvU8gVN
 b/5q/Fc9nPYgbRubC0VcQ6GEMjo3oucG++v5gwpMRTiFrG1AqAxRe+rX7Ju5J3N1Zc6q
 IPdoM0PyrraCQiyU5tAGJxrmb88ZZJuxe7RWsfEE+slFWKrfKP19Qowfj7f6YVskzpCd
 DZM9aZka1sXUTo70YjLWNrDCSUePIKmL5SvZ0hWpN7MOGUehGarCYtu4GvZ+INazG5Zh
 qsjixOAAkv3jnHwpgmakJa2q1i3PAkAFOD3IgbEXJrsKTpzv6lAcDfV5JhBFVqcc80gD
 6Gtw==
X-Forwarded-Encrypted: i=1;
 AL+hErEJWPiAO03TTX5NfopSaXFUhQerc4S4iB1h/0iRYiHXnlByQdT8RUKdWUWgwXA7ncW2ecAAyYCTicnATJg2KbE=@lists.osuosl.org
X-Gm-Message-State: AB4q+uE2EkZTNWLMABEgs3Ip3HOzCq+STPLMYyD/uv8hIvsUks1dVlp2
 3SS/Lp4Ruv6Mh4LXQl6fGSyDHJI+6Xt7G9zGZItrVaYl/tbtln5CYZBk
X-Gm-Gg: AZFdTZdBcJ75mms/nSfCAXGl4fALRvD3SiTJWntayZfGK16up6yrQEhxLuT3NwwD2Ff
 UeKzCwP+UTsz9WxprXtkJlYKQuXFvIkckpQSvGj6iLyRQ82joy6DQ4QmpkHRueej2TPImD1sf1O
 sUNE1gdIzC/cvm6gTWm4eNSec0FFstH8T8Oue1OgtgEiU4rBwqYWzY7h1hqQPFmcv7VnJayezRu
 ASY/S94WQ9DDn9vZRt/nLEbDRCBvsaCcRTnh68dj8nnbHCvL9rTYBuTUqba9f6nKuLL4C7RI4ts
 k38cRr0eHfsuTcfYX8CmDS624mv/1swDOnIlMm9i55KdNRVBdBYQvbk0RnHvgxi+RrSJsC/t6I8
 c527sVMIknLh8jR8la0N48XSvo0PQxsdCpBqLN6EDmqQ+mwuUuYt4UnXNFxgqYdoeE6SUu+awmo
 by6G3y5U6AY+1HrU0ZhkcjUJYEkaZVHt5lQn/aoipxTNH9VQjCG9Rvn9ZQKAd6+wz1FpUjYkxH8
 +bMYnNrGkneTaBGqdEU7YB5Ytq8j8jvQaGmwse/BCfJ2D/+Wh1p8cC9I4pcn7mlJArrTdJGwq4V
 G56w6y5Qvos0/mqyi1rUYrhLLn+4DvTKyEFMb9+Scjos2x4uzbFrQ0zqA6yIcU/WxElAgfE4+xP
 yW7TP6ypTJBoW8gML+3jUS/YWbT7i56DyhBvHg58Z1iSp7rqu0hNn7tIjOwvDThlVsd72ixoMUg
 9xe14MaDrpp1tq0A==
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id
 ffacd0b85a97d-4ec1de5bea1mr2425916f8f.30.1797502660830; 
 Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e7f7sm11681823f8f.9.2026.12.17.02.17.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Date: Thu, 17 Dec 2026 13:17:36 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
 dave.jiang@intel.com, alison.schofield@intel.com,
 vishal.l.verma@intel.com, djbw@kernel.org,
 karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
 ogabbay@kernel.org, yangxingui@huawei.com,
 James.Bottomley@hansenpartnership.com, mkp@kernel.org,
 jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
 carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
 qat-linux@intel.com, dmaengine@vger.kernel.org,
 linux-media@vger.kernel.org, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
 linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
 linux-staging@lists.linux.dev, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
 newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
 kobak@nvidia.com
Subject: Re: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Message-ID: <ayO2wGVKedL8oW7a@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 05:16:10PM +0800, Richard Cheng wrote:
> PCI state restoration may proceed even when a device is inaccessible.
> Accessing the device in that state can cause additional errors,
> including Downstream Port Containment (DPC), as observed during
> MSI-X table restoration.
> 
> A PCI device may become inaccessible at any time for various reasons,
> including surprise removal, power failure or DPC. Therefore, checking
> device accessibility is inherently racy and can only be done on a
> best-effort basis.
> 
> Reset and state restoration can fail independently. This series handles
> the case for restoration failure, while leaving the reset part unchanged.
> 
> This patch series guards the restoration of PCI device state with
> accessibility check and propagate the result so callers can decide
> how to handle the situtiation by themselves.
> 
> The series is categorized in the following way:
> 
> Patch 1~2: Report inaccessible device and propagate the result
>            to the caller of restoration operation.
> Patch 3: Pass restoration result to reset_done() and modify
>          the drivers without changing their behavior.
> Patch 4~7: Modify the driver that will affect their original behavior
>            due to inaccessible device.
> 

Part way through reviewing these commits, I realized that maybe the
cover letter explains the motivation and it does...  I guess it's fine.
What's the story with the MSI-X table restoration?  That one mention
that something occured is the only description we have of the bug...

regards,
dan carpenter

