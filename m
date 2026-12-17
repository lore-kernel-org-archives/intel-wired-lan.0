Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84789606A336
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 10:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VbTasQ85;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNzYypLS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5B72B40BA1;
	Thu, 17 Dec 2026 10:08:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h5x-ToR0cy34; Thu, 17 Dec 2026 10:08:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BA05040BA3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797502099;
	b=XHMn9aloHtAVqhEl2RgT7Levd9je+8AYafpQMOrNBQOz1wPZagQwuC/aIg67S578NE8X
	 CPk/W3Frh7HdIeRZfmbakX6q01+IY7etAHmmC/hK9i2tHdRsYADcXhtuJ4qc0Eb7cSTL7
	 Wr9F3+iSXfmfKABSN2ZsxhlPF4/hYf9dTdcBcTUQBPAGoOqDVg9sei0g2qYRSraDF4qKX
	 s3IvhE6A7LTW2dr94lZHD/tDcKUawNQjgRy57RmCVA2QeLtMMzkL/UZTOuRZSUqXiGGj/
	 ijeiiQZJuiJE3cK4IQLbnAhJeVwO7ZC8Mp9jBR/0MP+O+CV0g8410Y2U8ZbsbmaBgQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797502099;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
	b=hPUqnMyIYrSeXwUAZ7918b+HLoyK1PszoWiouXeOq6waRdX4nWHMXyciPMECCA3BzV8l
	 A5RR4dz/hgMwX12Q7OCC3lryVZpdmmYDvB2oMmevIZsb291WprhHXCNtXMimQqWG5HZbM
	 WmcjQct9fCzxMwWbTs4jnNLZ9Fnf6k+VkjCVeUqoi5JqcsctZTYVC4PFhX1bOs0FrhIu3
	 KZcy6/TY1VtX8Zv6aKp/OnlbZSO6/DIPonK0x1JYOnXV1LALXMi9nr2zjZTz77q868BTf
	 J8IU0Yh/nenXztwHFJrU3xpm/DjpAHywvCq0fOcsAoe/eQrZ+HCp5wTlx/3OiixAPaw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797502099;
	bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VbTasQ85X3XvmQPKmS50l+zCykTlhhnn85XkdnwEVOeR2aEPc+ihusU81V4aOgml3
	 NjwPumehj9fG4bMEMzghnT4+JMF2YmIA8NiDRpSc+UbQaNdT0C0NKRK/iERK7f3HUQ
	 kEDf2DInZQLVnoiMKIyDqySBQC860yKhnxnD26W9MPMqbmp6oMHDS04SFPdDFWl6UD
	 tbYwvO+blvNoq8nQDU/MpK20M/yVWq9LBCFE8DCreG9jQu1XBDo1pDIk7YwyO5oEuP
	 dgMWEHi4lzLrEmOVfcomSiT9uZE+D3sowoTN+BD0Sbw8mgWu9JQanMxrFbaBQRqHif
	 13RJ3X6bHLIfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BA05040BA3;
	Thu, 17 Dec 2026 10:08:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id AF914D7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:08:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9579B60B72
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:08:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5iAViob-Lruf for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 10:08:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A1BA360B5D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=error27@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=LNzYypLS
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A1BA360B5D
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:08:16 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so337747f8f.2
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797502095; x=1798106895; darn=lists.osuosl.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
 b=LNzYypLSJLTSY8wsE9bRTHkch/iu3nR7yc2i5BrR2Prc6CMMbzWH1GgeElCbS1YENx
 Xivqxp8kbDLbgD10Rvv9ltVSBDjt4sJq3qy06qbtdanjkEWT4jCooOSlthP37XDcxnN3
 /xYX1jsowccgccK1qyiNo/k7IHWS58Gipq27onyBnBHjRNI2y3T5NghtT8Xj+wFfDwPh
 ztYelBT58iTHhdcwDJOlXB8heYqfk603+dSfv3qRVg2DqV7GlQF4twJdT4TTXIf3BUjS
 96afxah8dJBpm4rh9Q4BVtifsZTaGJO1GIW6nY/L7/8Eywp1WLawPcuDLL9FQ12Bqjwa
 5WlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502095; x=1798106895;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
 b=TZb0cyeCZTnzCkEw8yBvwNVfRDnsBMhrmx91MkM8F5p5UQSNTJBMsRPg9MNByCcNhU
 TSB3T5PwJ8VOxm8M407NJZ1FBlnOpDtEw3+4embdzaXTNu/Ifjc+qk4vNe3RrDxGy4s+
 BD/N1mvlJtNJ9tRKnPHwAhAMbgdhKmhbdzb0VR6WTUqrK0tFhcz+oszmsEexwXltaJ6/
 KY3OckPLlmlJakvjHYsraLggaSYQrx3BeR1Nh0TKAlXM7EgTsURuZHNFSsNnR14MCH14
 +uOdQDNpf4OSfE/YmJje03MjoylNpaSWD4W7nJFbR7sXYw3hKt7kJX6/EbWrCCHMsvgD
 R50A==
X-Forwarded-Encrypted: i=1;
 AL+hErHwYr8Tnla2CEHUdhIhPeSn+pfizH6azMZ7r/UffAuVL0NTW4AHkYsotCh3A8N4Xo7uY7mV/O7lpaXDOKVwJpU=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFjIjQnWjFEsGirV9PPTUXDsbIdWIQCldENezVw9odlW9S2apLV
 yyRRneiYRat8KHf+Qsn7A6EtTOAKS1UwCforkk83YieioDHMZbJCnyKA
X-Gm-Gg: AZFdTZcWGYtplEXW2idgbI51WJD8VxPUZvdE3Fa5CfxHwMbaKMkwn7SqDTa1UNiawDt
 Z3/M9LeeWPCcXd13USON1oR+clMjkIr4rzU7mpk7Wr5m8C89+vXsvvUhpcdZ5fqMzLlLDuLAfHo
 xTMacybc/jdd/N5q7YIyWDxQULY63A04rBEVswkEtQTr/Cesoio6eooV5jADR6nScmfpcoB0oVp
 v5ReJQ5yWa1BvvBmFgOoIUmOmIM/B/FI7g7a7nuMSFEZCpq10QqL0ILP9aL9vdjqO4pUKmx1XVx
 ShKf8D7X96aqOmWpybQp4pXmQtjVmap5ev5dOW5B+wo6Hl5K6Ix6CaekTEr2AXIuIgvIZ+fYT8z
 vCMZn8Mo65tb1RWIAfrBkReTH1LMibuyJqulRPyGqnlryxqPTmVQ9M+ul48k18zG1qT1/aZa2Br
 tLNieTDKzX43rcGWlTQW1F+YwC5YlLzxOhZkg/GfV1B3kaSJEZ+GJ+knOeKmlLeQ2R2YacHwPL9
 ZMmVX961MNIXPaybMEaFbyy9SkqHdz4/oYPNlYlD46vCuWr2XAyu6j+Ovqv6/q+hy9e4r73PRZj
 ZHnWjXGguMAb9pccxyxRxvNJ2kVp81QCCLuvHnvEOUDMQGbOHXJo75DotHV8/OH21ph5+ugdP30
 FuCUhbfsulErTusCyfdgBVeRJN7OvK1L5ylgUdvI5kUaEJ90SNKIlv1RWEStz0yJIEmtvaRVz0g
 qaj+rZan+M/WzIgg==
X-Received: by 2002:adf:e007:0:20b0:4a7:1428:13dd with SMTP id
 ffacd0b85a97d-4ec1ecd5f7emr1695616f8f.21.1797502094781; 
 Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4648sm254441f8f.48.2026.12.17.02.08.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Date: Thu, 17 Dec 2026 13:08:10 +0300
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
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO0ilvHXE2GxnY9@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-3-icheng@nvidia.com>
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
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> A successful reset does not guarantee successful state restoration.
> Currently, PCI function reset interfaces return only the reset result
> and may report success even when state restoration fails.
> 
> Return the restoration error if the reset succeeded.
> Preserve reset error even both operation fail.

It's unclear what the motivation is for this.  Is this part of an
incoming feature or does it fix a bug for users or is it just a
correctness issue that doesn't have a known effect for runtime?

I'm all in favour of correctness fixes, but the commit message
should be a bit more clear.

regards,
dan carpenter

