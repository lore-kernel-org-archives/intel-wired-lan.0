Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B5A606A32D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 10:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0s4AOBWN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QmHkK8BD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B8EA360B72;
	Thu, 17 Dec 2026 10:05:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UcfROPdaJ9Li; Thu, 17 Dec 2026 10:05:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6C1F160E9C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797501932;
	b=sIZREDEvDqG6acbkZw7yg0JqH4HHQJJkSoAW+v0MMslI5b9+znoyKYTSYq+YcO7I5ZBY
	 uLc7JkhRBw0o9a0fcpNFra3W5sUpJqSWvrGm+UiSu+8+QdlZFSXzFjf2AZDFHNHPtNdBy
	 BaK22Blv4WcnhCU9B9cWdkv/DYziZksyHmray2hgm6jXdnVif2Q5dvnlPrN2h98V5c9vj
	 VuEQlRqmbthnNWZa3Rzjn53ObCJP9bibfYE8NOWPAsg9tnW1rClSgjLnDZCSbj/UADZg6
	 /WRk2fFv9Uj0jEXJDouZwXt4crcHBhqvTYte+ltVx1UpdoY5FGYJ56VWcxm1gG48gJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797501932;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
	b=Dru43iemOxORPa7kJPJLbfJpBk3+leakqix9/lBA07jy9/Y4mHvC/x3gvT1WA7hbB1/+
	 pB+kUfncRI6BoOns0mZIl+dEVCBAUi1GhaHFmNGpXY3+CaneLYe680PVsvw688Pmjy2SL
	 KhXH9GIzIjBugsY38zfwhgdczRyv31brPsy+nDKCxOwIxCuXu96V9CJjV2Sjw8LQMcI5O
	 gTlyoFHNXQIB+Q+M6SPRYxq3zIo7ySuuAFJptsHBACn/gUZPBs+V+Vci9MdpCo3SoMD2J
	 wJZmUtcrjP5PKcMwMUrq4ZxYarZxAAl4o0fy8vPuZHQ7ZIM2Y5hkrGlR870JzurZfZA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797501932;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0s4AOBWNTYIWk1UHTrskMSpq6HlEO2CnGWxGsoSR0wa384vmmnzMRBWYjYl76Hmku
	 HXzJ3AvsTvvqqLbUp2B8mk113Wo8aHO0NUcD3mZeT/XIMTmpSUc4mIYwPQUHezVJnx
	 HKZDQd7YM+dmhb42g1uVOkfykO7JeCkPZR+yueGj+KbQNAictOR8Xjo50Oa2T80mu+
	 XbyzGxeF5LSZbwE/OgQMCYl6iKB1WT2lb0OEoIFjlLwgInGXZJbE5Ubc4nw85O11Pa
	 lwXGkFhoQq/c2vcrW8/aOMk5gCwhWZ30nGivgc5OiPQinuDgOxrmmM4cA3KzF1+O97
	 jjg+WT7h0Lfjg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6C1F160E9C;
	Thu, 17 Dec 2026 10:05:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 68491D7
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:05:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 59B3C406F4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:05:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j08aNiyxBo0F for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 10:05:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6B4944067E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=error27@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=QmHkK8BD
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6B4944067E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:05:29 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-49412eb1474so332100f8f.3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=lists.osuosl.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
 b=QmHkK8BD95O856UWEm+Y431fh7fPFJj7xH2glsyEqr/L20Zgx4G0x6lvE5bmD9WCgR
 56hqHQU8mqgfUG1zdesdC0sH5oSzFXG2vW7s0t2ypv8pvDaoNTNXsd5h9sSlJrp8P/QF
 py0imrXOG2N3idHt6LgvnuAd/IPXDDtkpmJmjCsM+XYu5en/lwpTvRTQ8TAO5h0Y8DlW
 ON+eWkE9MQ6b2qdpa6qW2Ldwz+FsNI4nE2yn8JHIPEa7DTDCJMpo+J//UyO6pZWKJDBx
 SrPUULMUpfV6Ge1Mfj4E0X7nDrNRVKNYiN7yT35XaKcCTeexlY/PQoyd2efY8LpLqzHb
 YadA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797501928; x=1798106728;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
 b=Droq0czDpZi03fe9o/4NGz7cU1+eoW0tf5mdJqY+RIPFTjy6lVASTp2/te68hvB749
 TrEMVFASDEKcaQrwY54s/68/oHKFH8LGmXg7D+papt53lfyajDEQHKLuJEoP6hxjuzn8
 qZf60w/7MZVxmhyAM4uEL/BUgCQE2dEFg4porGteD7FbyvdsNTqDpw1Js8Eaf3QI67db
 T3C/1iFAV9HcQeuviFGpeCb7eUT/EHtN/wA+Vfo9MeUKXuJ8Rl/0Dvs9ODbuAsaoXLYv
 5qoDwBbkpIRjpGO9KhuOQy2OJnZIQ870Qld8i6DNVP3gSxO5D15FBB7gAT+umtH/xxMG
 RxuQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEm67dFg7sLQj34585kSubwskxxZcfqGYPvn/1bRNa5AywyEHtToc66Lq6rZe35mT8lU3dkmpCLB/oq5lFdaAo=@lists.osuosl.org
X-Gm-Message-State: AB4q+uG9I+NZ5ZHZXiSpuh78rWFlGkJy68Da+7qKfLk5bJh2gR94znZx
 zA0JVQ2567hufp/fmihDkr5lHcMM0d6O8kPHVVveftrHTcd98YcBMw5P
X-Gm-Gg: AZFdTZdVhktj3Z03tMTle/1P0sX/YHIqzKDxQ5cl99Ab54EvIYBWJt7Vw71XMTaJNiZ
 lN4HrujxkHluQQhQcFgA8sZRDFOvcDgn9KevhBAOcrNlmgTe1XnTPNJh2mY/SB26qDbbwpqwT1T
 CbNeJ6puoCLXr4WsnI+g0yu6cSDs+CqEJUSXPGKQt2T3n+ZZrFnUfL91050BAy1K+ncmAsVGMzr
 OvXEjcZXCNjuJL5ZCksxer6T26h05MM0lK0ZPNrx5/7VZI3ekmkK2b3EJxwm5ZYtKFyoFPYRIaO
 uGWoepEBdfFauJmknl4Cm+G+12tqMSgvDYLZkjuKkDhEjKK5BMeb5jN2eFUkZQ/4hP/jpENlJRC
 2D7LeauWbrENV2yms/w6Kmgr9a03HxAUpDFr/Ou8Wq38qQVmpzW0SQbZIQc+XiFO/y/STD9Ryuk
 MZTXDja+budv7YI6zRoozMIT12dNn3v1v7C8MK9qej+niNv/bCyPxnn2d+4aHc3ID/PYhCdiKo2
 aW7G5UQwDJ64HlxCKXM81C8HH0O7uWthpNMpJyntHShkeT/t8vlz4sX994Ohfmhh1WNoHDQGSSM
 zz1QqjHOx0scXLwZtCCm2l7nWPPN3zyJrWoJQ8taqPlwpVcz7yJhkc5/R/OjhlUIDhibVZSckZ/
 Zly41P5f3mWfcuJvBq1RBIhoF1TvzlEYR+Ffg4+SRPH0A1AfVFJiwUEfY5aHPTz5J9C5hrVoXU4
 z6fN+90oLDeXGYhg==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id
 ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657; 
 Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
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
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter


