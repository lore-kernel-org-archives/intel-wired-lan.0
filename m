Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C81C606A686
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 16:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=BJCJOpYI;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o97fjv+n
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1BE2780D66;
	Wed,  9 Dec 2026 16:44:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id emInkUK1JpEa; Wed,  9 Dec 2026 16:44:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3C1D6810EA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796834689;
	b=Nl4bcMg3zWGHmGwza9M6IZP+2dgzJDgV+HrkQtQ84f2OGrgp1YrKCD0nkVrxmCeuVILJ
	 WZeKUwN6ayeoJCfPlk4CU+7JCJwquZc4uEmhRIhFaeTcgQfZBzY2+JADqI4DhHd6/73cp
	 95uHZLl4PSHx38nhfyyoBnOTMhK0HGVWAvY3tM0EHyL0tKaC+I8+tJT1MZLkW8GrM86s6
	 CvhFgEDgs5YENv32gXF8uCL88qxtHuI0N5Tswm2zdAPp/qMSLu6cylfH9lOpO3FERw+s5
	 sUPNr56jQq/mmDVbhVogiw2vTrFoTrnws9rVVAN+uzVrQzgdE4v9gDvamHANVVtjvEg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796834689;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FW9e0azz8Wkl7AYbePUYiSOaIQelq+MpTK8VQK4TDWE=;
	b=KA94NXjqB+ZtKAfPVZezRVOH9xFpqnG3gfBA7td7QJXmrRRHpRjuqBjLOdMiJfYpq7VC
	 yikQSovQ62wX923djj3IzV1DxJo2ipNCM7ZjjN/Pn8e6uH65pbsJzqSCwnEwhEuydV+SW
	 HD4W7Xqisjl59o91gJRDCVwZBHzlwzJaa1a7/L1Nb56JxxoPYrer1QQbS6U10mOVfpZ86
	 BRGcmziboSJDlTZfQ/yutnanW+iopNw2kataIK9/ksudFm2sHLP0we3GHA1aVM4Pdi/Xk
	 D16xAhq/ms32NCLd5AQ+x4Pg6NTqdR7ntrM6NZOJ73FpWVbhXgTe1KzyqtOof/27b+A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796834689;
	bh=FW9e0azz8Wkl7AYbePUYiSOaIQelq+MpTK8VQK4TDWE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BJCJOpYIYsXqOfb5M4CHp1Z9840SFMfneEJ6ACdOayN/EOhmbTz6V89rHXGc9uPfH
	 chP24OZlkKtO5aNzsCRmaI75vCL3tpSrdinFaEDdm83hZ+MobbiPTGbV3z6IIvApPJ
	 3IGYo2qLdko8QLPCKdG6jGKnKa2VeMhEmUtMQLrL6vhyktelZnyilFbCag54jbJXZ1
	 3kbt1Kkjn3iab13KPVH7WTSzEb9+1YxRe00AnyAdtFkag/kieihQtMBSv9H5G4ikCt
	 BkmuDRVsEkZka40DdD+/EGiUQ5FxSzewA5ZnnUqwDv46kaByvlwlssSDu/9ygY+f5X
	 sUtnhzDm6TkwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3C1D6810EA;
	Wed,  9 Dec 2026 16:44:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C3CE372
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 16:44:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0202560A50
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 16:44:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f_MAsEczjCs5 for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 16:44:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D0188605DE
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=jmoroni@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=o97fjv+n
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D0188605DE
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 16:44:45 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-862b090e41eso653155a34.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 08:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796834684; x=1797439484; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=FW9e0azz8Wkl7AYbePUYiSOaIQelq+MpTK8VQK4TDWE=;
 b=o97fjv+nsXAhzb6zp7IOuN0cnseSqQOjnQelS6HkLnbdGcf2vh7fRGKKz39AbRtgtw
 n7IcxSHwXtF1m7zaVmgs/+3BMLbv8s10zvd6woxaZdGJE5BdvIulCm2tlJYFOFdieCzy
 ROIiUOtOxY/Jsz5M7cUpmKntG80sB7/Py4829lKz25ke9bf5+t5soYVhBk3YLOPLALSL
 zILFM/YtFHaNm9lH0mwMh5geYL18NFHx3fR8vaQmKWeqjl2JD3UPfpRS/3Ly60x+BGO/
 hIgmVPlOHHEM6nUh2Aqb8XLWsb+TTb82hmUCjsoKJ5xZbKQYumFM1HHeM4KZCpHay0Ia
 3LLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796834684; x=1797439484;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=FW9e0azz8Wkl7AYbePUYiSOaIQelq+MpTK8VQK4TDWE=;
 b=euwhppJ1NcbcnXgVSz/ZpNkpQx5A1eIMscS/nO4exIAjb6hKrX7spqaTH0DP7PWk9c
 h+qSfPYQH5fDDU2hdqeXDt2H4q95chcwgOcOfaP3CqxbM52YexsEnYAUQ87qb19/RdI0
 WaMgbf9CYH4kOLl9EbuPPR0QVntL54BieSR4l/VLn6sWdjA8V70+quRPm2QQwlYwCZ75
 o1P052V3920qvuuTD+UfWojJhfc1xNtcBjfIH5yWa7Qye1UZM839SdPN3MU5z0dp9Qnb
 mSJuHKdQeuYLFbT6esJB20MV0RYJ0p0+lMEKxb7v9se5gRMQ8vBxIL9GenS8OxQDPoxw
 85Xw==
X-Gm-Message-State: APuU4Z/CljrwJ6eQaad38fTPL8alkf1yUDekMSdIuyTkoIFZsR40J1jG
 9ZZ/LUEFJMtr3tGFY+LOa/6ctycd0Xjuiht0XQUlTknBYjIb1jD2hthUuE9pY+INQeWV3NsfLj2
 ZMhW4ac6FXi5q0mgKDMeLO8zOqui71XIpvgKVNTNI
X-Gm-Gg: AZFdTZeY0ZNg9ky49R8VAVG90PwlePPShIPH3pe8AHKf2HgjNOX10g3i0qvuwnhPzbx
 m4l3JQXVEdJ+hIl7P6iKJk/cIy9VdyiyB/kYqJn3hsoXdCRLU1aa7429ZXW4skCkcNpqFLqS7/l
 xK+YhcPL/WzUgNDdNkRWuwAjm//HuyZ2zPs7CboF9tPqnXmEdHeb9yVIaHC3fQ4JM0e9DSkKzl7
 Tk52z+RfBn+n5N+rMAzGF8/dA8yegbgQbWlntVGUn+AIfyhAYFm9pcf+YxU9+9CEeQwE0lxVNuv
 yilGMsx4N3jXLKIzFwcEjapnylXDyVPmBnNTghS9w40LwbINVNvh7FJ3n7Nb55V54XfS1Z/EFTs
 ssVJFSXFOFgCgccHPz1Rd4lPg2zmp5K8KEvyClXW2826He28GRVcMd07XxBLI+ReHyYQ8TvPJHb
 JH8R4qqpVqWnQ3b+FoUz/Br3L+2sbOAAeUy4rmK6QZTlIlNs/ZjqZvxMeP
X-Received: by 2002:a05:6830:2682:b0:829:2af1:a07d with SMTP id
 46e09a7af769-8643c4820a0mr2334455a34.5.1796834683450; Wed, 09 Dec 2026
 08:44:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com>
 <179678573172.3307.6641439361327020066@kernel.org>
In-Reply-To: <179678573172.3307.6641439361327020066@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Wed, 9 Dec 2026 11:44:32 -0500
X-Gm-Features: Aa3M54okIi8BEYBz8l3eijldbrVLiT25llUo19e_cw8kHovIONHP_4jKTApFYBA
Message-ID: <CAHYDg1SOV1BxKE09jo0ATzKCCEJAPC=CzDpKqceob0r3cMahRQ@mail.gmail.com>
Subject: Re: [PATCH iwl-net 0/3] idpf, RDMA/irdma: Wait for device reset
 before releasing memory
To: netdev-bot+sinfo@kernel.org
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com, 
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, 
 linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, 
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
 jgg@ziepe.ca, leon@kernel.org, tatyana.e.nikolova@intel.com, 
 emil.s.tantilov@intel.com, jay.bhat@intel.com, joshua.a.hay@intel.com, 
 madhu.chittim@intel.com, mustafa.ismail@intel.com
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I hit this in production when an unrelated device error caused a CQP
timeout, which then caused irdma to request a reset, resulting in the
IB device being deregistered while in use. This resulted in the IB core
warnings being triggered. After digging into it (manually), the potential
DMA-after-unpin scenario was proven with a focused test (all on GEN3
HW).

I will include this in the cover letter if there is a v2.

Thanks,
Jake
