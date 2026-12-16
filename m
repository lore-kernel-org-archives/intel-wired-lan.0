Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A20C606A6A0
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 18:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=tFq9JGvL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fulFxJ2b
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0A33481FAF;
	Wed, 16 Dec 2026 18:09:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id POT4R3sMCVz1; Wed, 16 Dec 2026 18:09:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 803AE81FF9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797444552;
	b=B/c+11obR+h9jaEALEpb6CF0ABlKIXqSb8WIm5+Fc9hshIdHG2y8QtbGOWsVOR/afSDN
	 vd5R0CwftLjoHZen0lBvyMzAs2Ybl4JGD5EheNJgBBaN6hNfLWk/Sdry8PMNlgwYiDgXh
	 S48bVJ5G8zSWOhwlkDAKgRSa3F8vVoXWA0Ge38bfi858gl9O61Ah/q+asY2gpe/vC3+mN
	 +30YVjfjU4OIQs9AMNeibUZey3nchG9e5wOKdZ1LZGaG5iBth864zWpCloz2LOjpTEYGu
	 FyqbQs03oAQRySSd5IGlqsjcAP8s38SkqRoh4Imyfof5Mv4eFiiGHXgkbftHbda1fsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797444552;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ZA402CqnFoNERC47hNEULBRJdCemw1HxezqA2HXhOPY=;
	b=I9HoKjP2OZl1SU9zuTkw0UZHMSCeg+Ovl2aSTSOVNc3k8j0qdOwH0ORUeg0fCQvnDlsS
	 lrSebWnlydE56kOmJigOLNE+yh7NMgfH41jLBN1em3PCHClxlg0tHYaUqdA5TIDSWorqx
	 UfSM4Xo+1TkmCSAEMxYmyZZbBZKOTlvhFtgZ8ezMlF1a9SudbaB8mKXLrLL1jSZHKQiR6
	 ii8IAVNe8jMGJ8zdx+j+YyxiWDlswJfQsXZ81BexIiTNVmF9q0z4A1vcIL/GZ8s/D/biN
	 uRVXSmbcCdhNmIUxXbrBGVyz7pl1ga9FYZ82sM0PNwbkxJwEgm9O5DfCr3acbuyr6pg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fulFxJ2b;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797444552;
	bh=ZA402CqnFoNERC47hNEULBRJdCemw1HxezqA2HXhOPY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tFq9JGvLC+uIaJWXGXoWhTE/IEk//A8wcq34XRlMBsS+S9NVOxcpc9LcB9JefvsOe
	 XNLrmBJv4xDEm3J1ybtPH1UHqIRFWifpRARRCRnALmkHxg/24FVD7SvZ2yrtArUNfw
	 YPHwRHz8AGNmgXW3I71+/hkCYPv54141I+PiEGuMKEnQmoEWIqTsR2D37OC1Ru8KW6
	 D0YxNGnR2S2/i4k/p/srFgyg19f865y4CdA3mp0QKDCOriXSib+QdxKx4JbDaEO0jY
	 XN9c4V9kXxsQRNkNgKJgIxeamdi4l2Xc0F7E6ZCYIxDkOPSGsyJ/Ec5WKFzb98PYJu
	 zp7qko00KAmqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 803AE81FF9;
	Wed, 16 Dec 2026 18:09:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DDF15762
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 18:09:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C3C3381FF9
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 18:09:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CMX-9mPeew2d for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 18:09:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1917F81FAF
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=kuba@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=fulFxJ2b
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1917F81FAF
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 18:09:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 83EDC637FC;
 Wed, 16 Dec 2026 18:09:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7CBC1F01562;
 Wed, 16 Dec 2026 18:09:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797444547;
 bh=ZA402CqnFoNERC47hNEULBRJdCemw1HxezqA2HXhOPY=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=fulFxJ2b7wsQMVzwPuQYA7y6bjQnDL/5tXioLJ9pkHm+IjaPyx+oOizei+/EXJi5N
 Y0/MALU+AmIq2a37/S9An65nTRWFbaqWlZgD4g/nnbaG1ly6MGQresUVrJDdmBTjtF
 zcl8Qs2pXrjMQpwUxVGaS8WAWCPNyntSX/OUiIe5NF5Iamtxy/lTfKHS/eeTNwUygy
 jbuh7mLl68w9k6xitNMU1K/meqwcaLFKuQIKANK4kb7pabzMPhEnR8tD5nsUjctdIS
 Gi9pADE8PlQJn6VTMnSGBWE2KV7gw5vUOzNkxjZpgZtGQf+N79zkk+BF3eJIqxldsY
 oG4KWsE1+sNSA==
Date: Wed, 16 Dec 2026 10:09:06 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Hongyu Guo <guohongyu@cmss.chinamobile.com>, <netdev@vger.kernel.org>,
 <pabeni@redhat.com>, <anthony.l.nguyen@intel.com>, <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>, <davem@davemloft.net>,
 <edumazet@kernel.org>, <stable@vger.kernel.org>, <13057616121@163.com>
Subject: Re: [PATCH v2] idpf: fix vport_id used as array index in MAC filter
 async handler
Message-ID: <20261216100906.41a083a8@kernel.org>
In-Reply-To: <43e42e0e-d099-47f0-a4ab-965b6e936a75@intel.com>
References: <20261126020854.233971-1-guohongyu@cmss.chinamobile.com>
 <20261126092627.255454-1-guohongyu@cmss.chinamobile.com>
 <43e42e0e-d099-47f0-a4ab-965b6e936a75@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 09:44:52 +0100 Przemek Kitszel wrote:
> no need to repost for any of that (as long as Paolo will merge this :))
> Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>

Looks still relevant, applied..
