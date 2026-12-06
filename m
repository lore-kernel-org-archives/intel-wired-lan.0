Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2EF3606A689
	for <intel-wired-lan@archiver.kernel.org>; Sun,  6 Dec 2026 14:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0gFH11cp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZLtJPtG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 710C18105C;
	Sun,  6 Dec 2026 14:50:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0NWP_vhkZDLh; Sun,  6 Dec 2026 14:50:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3E6FD8100F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796568645;
	b=gYCC+kLT0X1wImqpTMLfsURlqB5zl+yqHxn3kDX8HvEOGELGoRWrS4/+D0FcfzHvhGWr
	 2GUlDh8a9Y7TQiV6GcSRBIubl0OOHkTOhFBY0fcHDG24SvkO/wPNvcdZRFDZTyKe+tYTk
	 Xh8V0d2Xwq5u32hiwo0wH3t+5oQocMUF8OEEbz5dHO+DnEIAsV+dychLfKkCUaK0hBRXz
	 eCCNxzCS+7dVO9MTVXDGrRhpDG8lI0jS3mY8/FDkycqxz5ru2895UrPQs0iVbBo3XwLmA
	 gLaYUfcSq9qaOfEElHaihaiYDwVlcWN4R6z9iUOFHqfGDLq/Rq9RgrgB0E/AK3v87hg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796568645;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=LIFNWOGQPmGNKOtBOP5OR5pMcxs5Zh55HcUc6AK7+Vc=;
	b=cJBRw82ZphspA46DUBZ0jdKslEeQrCRmYyIHlmSxzPfjUwh8sKO6Mk6GsrLpQYtto60N
	 FkjRh8VUtO5CYCz3gO7b7cpQXLTwVzpeM+WMmHBN3ds8lwUx778t2idwSF1cxePIbtAuz
	 Di0ZxN9/WSwpVRe/1QNmVJaa3+6nLM2259ddkDpQeU6QlIqAYFRBb9Qx8BQ+9UkyUw33Q
	 a2LKXLpWhOIToC3O5TSwgtEZO90xAEpke0QthYkh7+rnw17Exv/sYre+ExTpAl0ltMJGm
	 el4Um0T1JjgDkWsxSMwAYolqcspxXI7gMI37EXjh083CYMCOfWXxCM6sRlyOETqPw8w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796568645;
	bh=LIFNWOGQPmGNKOtBOP5OR5pMcxs5Zh55HcUc6AK7+Vc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0gFH11cp1YIBD6pv+V5uzjCX5qvj7+M2A2KVGMtcHSEdbEBwy1KUFXzrMvBvkxoCe
	 qUQ7B7ZTSpsUw/PZY2Hfc/Ao3akoRvc8JZxAPuel65yaaOWXrOdRcdJ0/VaUXZ/iVi
	 nZxNzzP7QGhPypoJJ9uj6MtMMCOR51pqUzteYgFiHaczpM7N0eTFNpo2uwHfOqZy2G
	 RcEK8LVBKL1QPXGFgjLa1LaXwWzIvSBHhZdwg74oFPkVkcoqgojSjcaBr1zzH1RcRo
	 STfgJlc+n9Kx4I8kC2Dnc71u0TcGH0UJS0nm4I3L2dichgJECAC3isHA0/mOBJd3UN
	 SS4hJ4Hbbj+MQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E6FD8100F;
	Sun,  6 Dec 2026 14:50:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D93D2C7
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 14:50:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6FD414052F
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 14:50:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ypGtTTTCph0F for <intel-wired-lan@lists.osuosl.org>;
 Sun,  6 Dec 2026 14:50:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CE76B4051D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1330; helo=mail-dy1-x1330.google.com;
 envelope-from=pavankumaryalagada@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=wZLtJPtG
Received: from mail-dy1-x1330.google.com (mail-dy1-x1330.google.com
 [IPv6:2607:f8b0:4864:20::1330])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CE76B4051D
 for <intel-wired-lan@lists.osuosl.org>; Sun,  6 Dec 2026 14:50:43 +0000 (UTC)
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-387504e1934so2637444eec.1
 for <intel-wired-lan@lists.osuosl.org>; Sun, 06 Dec 2026 06:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796568642; x=1797173442; darn=lists.osuosl.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LIFNWOGQPmGNKOtBOP5OR5pMcxs5Zh55HcUc6AK7+Vc=;
 b=wZLtJPtGaqGOHbmoX8gaPgK3zb3razCGYWIxyNMFrQRjBs1TvBNRICLNMHfiFW8isa
 Xe83xYQI4uaGqFnNbnY8tW0j5WTRfN/oDOIeyC02Kdfs8D+t3zepQ8wcnE5wl44YsLvx
 P3oZMJvtWAFCAvys8+brtCnJTLVHrVCPc6x4g+6WOcPhUFLaeKgGdE2HgMNzyOe0hrKD
 tDA/iXPtQ0WKEY1LOuJYbKcJJnX46d504rjnf+Wx+ZYzoQKwVzt3Q0x+2vVofg7g2XDU
 Tf09n067hDe4vERvoHDReFmv2LCgPux9QoaxhB6RJftKBlYITEDQc49JweByw2znJZ4G
 28fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796568642; x=1797173442;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LIFNWOGQPmGNKOtBOP5OR5pMcxs5Zh55HcUc6AK7+Vc=;
 b=Y4aLvjbktPm3+M7K8CrWhiC26iiddVmk05+W7ojDMgMnn0xuJ+oRX25w+Hm5Bb3Slr
 e9Lab7FAdySlweXndWdV9WrlhvKaP9Op3leJuAvdSJWiMToVIAdJeJO1YXctZuaitEBr
 XrSnUsricZ7+O7sMi6QQLor/QTsV6fFi1q9ixzn0HDwwT6UJhrQXwXUXLCDfiMx3/UhV
 0HMjeMDG/nJVOSC/o8bi+JJgUNl9q9uUy4ZVyk2z5EPG5p38ocXO03ZuVjkzb8OVXoSG
 oGegY8WOb2/9/TmDUdK7fWLTEaUkliE4M3MZ2pb9xQZh9rm/XqcrVeNiFSfDCZKjqrBN
 eQQA==
X-Forwarded-Encrypted: i=1;
 AL+hErH6GRMSUZMGpd0p9XnCiH102l/VyLH1czK9GjAT0LjLsbuxtGCKK7JN9dhMm8kIfYlcDOPH7iWGp9i7EpeMSbM=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHHgdy/sboIEj8PMMKtv1Gfxt60Kbb75yCd1r5WK+Ix6DHJu6ZJ
 ViZ8JmtFwVve2OOh1h8+nlHHmyIQn+dnjBzWgwFJueMg53rpdQIFCqNC
X-Gm-Gg: AZFdTZffVedkZv5rA1yY1km67IpMOioOTh/txlrgRKGJ6TI8MFkufpswz2ZiIggh0pm
 FlFz2R6DNV5ZtYgATZiBBHTcFvmncaso+e7p2slQw/UZLo9/0MHqlz91Q4CE4fv+QXk2LFJvJfm
 XNKfGercUxr1PvtBYo24Eo9Q0cdY7uCUkus/C5jdXM2R8ojBslZHKmpN9Ci2jUSe7bUkSViuJca
 MEqn/fwkO0+W2DJe9xfc3lOBTqn2byeCsa4g2Af2PXHjqlKwpmvNySGU2+9Spu80tlP6cvTT8eX
 zVyniwXCkbBldo7LrfVGm1N0RKQaSi+OqSNIrveOhMVVgYkDa9ABofnHHhSs2+wpvPfPDB1we2B
 inSy6L5DJUtwiNTEr8bp+cA5iyO6kNoyaKrSIdQ1bDwlI5cTrsUrTBDN6l64AXuSEsShLwyVb7H
 ZLacw2xtEG6KdoAVtxcFv/CQnHyUsapPYpAXxdEQwLx/gg+Rvwyp7ACB5VeA8hUeWg3Ev5dcX/k
 bpdkSVUfCuSDuWl1DzROtHJ+SMIaKza9/9q8twAVJ9NQOJfDNt6Z0sSj1kMPlkYxxZ2OZb0ypQV
 05rCzEd0JMvz0vl820R453b7YPtgX+DCzQ==
X-Received: by 2002:a05:693c:2183:b0:386:5adb:ac25 with SMTP id
 5a478bee46e88-38752186620mr8467944eec.22.1796568642430; 
 Sun, 06 Dec 2026 06:50:42 -0800 (PST)
Received: from user ([2405:201:c052:b08b:98e7:3869:1e42:af48])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521e5626sm28404733eec.17.2026.12.06.06.50.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 06:50:41 -0800 (PST)
Date: Sun, 6 Dec 2026 20:20:14 +0530
From: Yalagada Pavan Kumar <pavankumaryalagada@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+e0abb1d45ac291ebebeb@syzkaller.appspotmail.com,
 kohei@enjuk.jp, aleksandr.loktionov@intel.com
Subject: Re: [PATCH iwl-next v5] e100: prevent shift-out-of-bounds in EEPROM
 access
Message-ID: <axV2Js-iM3VkraOl@user>
References: <20261206144039.7882-1-pavankumaryalagada@gmail.com>
 <179656819488.3307.399799721157617185@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179656819488.3307.399799721157617185@kernel.org>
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
	FREEMAIL_FROM,FSL_NEW_HELO_USER,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 02:43:14PM +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested this patch using the syzbot reproducer and the corresponding
kernel configuration in a QEMU virtual machine.

The patch was not tested on real hardware.

Thanks,
Pavan

> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> -- 
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
