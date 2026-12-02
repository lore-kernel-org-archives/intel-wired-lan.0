Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703CC606A31A
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 13:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nfTOjzuL;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Rusu0kQG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4945740611;
	Wed,  2 Dec 2026 13:36:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id trT_Ldz6BoT0; Wed,  2 Dec 2026 13:36:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5B49340640
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796218604;
	b=nqNxBfFl8Q7ZOHL6t91tj2/bCVo7tgyL3bkrpW7TfJcOEPfizXxaAxMkmbVCYarungeF
	 mAkSyiI8dhFAuhVWecYYdz+0VxZSv++SMCqwlsULJryIW+cBaTnC3lXktx5dZ9zeXmpmZ
	 ndm2O9Q2dioUCMM1jRFswdjmr1sOHC3VJAT1GxFnSBZVZFnk2g/cqoXfBJxW2eLzhW4pS
	 n7lVn6SwG2V5Noofo1mVyqSiiiZ7a0kYeBoz9LW/gckcW+YEIxDnpvXEMo9lqVftZ/Va2
	 UN9QxlhmlqGpkgulWyUgmuLxE/4L0SovjIzR1MLTxYKeduHbtRnHEW++xxGbvNm60Yg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796218604;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cDrY9RrD7l+aoZCUYJRwDoviHR8zfgBTJfRp4mKnrwo=;
	b=cldNIcK12M0xiRGd2hoBGOjBFbt0lAT39OzezPvsohEliyrf2g5xf7TNcYKaqYWn93ra
	 3F73qO6eZbLSsEum1VtoT6di2ruqMbaDfxxfMb5FxRZAsCGBpCowGCD0eZeZVPlcSnvZf
	 X/LjPSC5UdkQ0azB4/Q2Aw5l7m8I/vQ4qnHdIz6F9DkZ+pYa9dI1xhmFqYFAB34uhZdZr
	 Z7KQ6HXHWUDhObyvuirsqo4p198yRK3nBNFE3OoJUT83q1HwLeuDqoX8HHM9ccZF3GIE0
	 tltb8jWW+wA2fe78wwHKMfeji5/ZUcEubdZ4rF4noT9WqaaRbUTEjkBY5sIUCUzmyKw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=readmodwrite.com;
	dkim=pass header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Rusu0kQG;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796218604;
	bh=cDrY9RrD7l+aoZCUYJRwDoviHR8zfgBTJfRp4mKnrwo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nfTOjzuLG6kVEp/xBIjnjMLtYVbytFnPxjX6yC0+V4s4KQlyH4Wh3AprembqkF8QD
	 eDB0Suou5p4xH19lXCCUoP4xTyA9rNEuve23gFueCTN0wMk0DRvnnvGzuM1jjl25W3
	 MDu8+7ygCpek/l/be9kcgkCctIyRxBi7pRrxO9UB+A0N/Rdxttuy2Etdgumu1Z9gRs
	 n4awfpqRStdn+shUHmjLqqNcBMWCph7RZw/JFUoZAWzqI5NSz1WWlgskoEolnlpVbQ
	 7bzofgkwuGrQawsEA1ssXQEe0AYuohNAhMD/AWFmDUgDutLtrVH+23wZUiJcBmLDqu
	 2M0/3Zg9EYPtA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5B49340640;
	Wed,  2 Dec 2026 13:36:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 99EF73D9
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 13:36:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7FF1440640
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 13:36:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PBg7uGRefkDc for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 13:36:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F3A9D40611
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62a"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62a; helo=mail-ej1-x62a.google.com;
 envelope-from=matt@readmodwrite.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=readmodwrite.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=readmodwrite-com.20260707.gappssmtp.com
 header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=Rusu0kQG
Received: from mail-ej1-x62a.google.com (mail-ej1-x62a.google.com
 [IPv6:2a00:1450:4864:20::62a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F3A9D40611
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 13:36:40 +0000 (UTC)
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c4203bbb1e9so2222196466b.3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 02 Dec 2026 05:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796218599;
 x=1796823399; darn=lists.osuosl.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cDrY9RrD7l+aoZCUYJRwDoviHR8zfgBTJfRp4mKnrwo=;
 b=Rusu0kQG3OUAFAeE8wYLNU/Ns/BcQjo22Uo2w2gz18zn+ALELfUv/TBdBFSjE2+Rxg
 13Xl8BvV3MmZa2hMWCWJviWm5jow5p8ZJK0adcVV3Yoe16QEjvOic7t1ccqW3N/eoIOr
 f2UfLtLIWzTh5fTXbtDZrOpfYoWelLv097o2osMsBLuytMCL30dxXLcKRI2GkvSuM033
 7Ia3fuzZAIvS75yA1A8NI2bPE7q/ZF6MVO4flow8dRSwnLEGu7CpCYqDGMa3WKeAUztp
 Q+HA7mXb+YTLH4by/odZ5NlIXKeqAQDff3CpOcQP0Cc+L19FwqsvMhfqOI0E50TQ82B1
 YZMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796218599; x=1796823399;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cDrY9RrD7l+aoZCUYJRwDoviHR8zfgBTJfRp4mKnrwo=;
 b=NLsepNQwXBgVfnMoNzQU/KbxSpTHDiYuvJVq3XTAiig18l/uyIRfixFE0Z3+J+xFZn
 stxiMZkMU1qqaS6uEhGHnUObYEF14LJ/bGxf58ZwUZ64mLFi1j9gL4odJgon/Oi7bf4V
 MOdmYcbzLXjeWlbS6+2fOIeS1XRYClZy/NtwVWP+yjNynKeC7uJUoVVaxROOB7490Z51
 zK/uLY9mOdwAMyz3FlvK81qiDRiNDDosx6Zo/+lPm7NCpRUM7W2Bgi8CMzcNKCPNLtEY
 VsqUOKIdj+dQJPNkXyfZ133eXyCx9Pc5ixj8eqBqGUGlOxTHx+y5Z+UBKq+t/lKntr9a
 Oz0w==
X-Forwarded-Encrypted: i=1;
 AL+hErHm5Q0zzopr99hxfYUiQn58YFnGR79fIZLP/Jnpg2Qczfc8OoZqIzWqk2ixxmRl4+d+owRe2125wSxTf+lQaJk=@lists.osuosl.org
X-Gm-Message-State: APuU4Z/LJ4Rnj8ueUWvriFLHXpJDVFqdJsE+mjnjU1C35RNMWSPaLnXu
 tq9NkL2JlHelTKoJvj8FSahqYzQk1Ggm9HDS1K0fxPWKLgUDjixKhHSV5QAhLuleDUk=
X-Gm-Gg: AZFdTZc4l8YI+afG+kcH76q2BJ5nKYqYxMJYGFVbb1RPCJ2KFbj+kgWkq7vVpvkD5uo
 brnOl6GWFhfYoIbxn6h17NigKflN1Fg/j4PtrRRG9NoVWY+LvS8+QJcgv+luF8W1Xf3jKhJQgLo
 EDVRSviVYOn2eg3TqnDDtnlGxrjlKa7hoFU0iexiBfGyQd+YKmSd3466KSm8DxrYQckW8SqdXVI
 aMY9rKJRQaZI0FhXIBFArV5YhGDhMFOEYdovT4p9hNmI/fJXn47n6jGyzEr66bs/Kh6KCN/NaN4
 EUBswR+Ew0/u+e6A3oru/kD+1/GkiYrfDjiFQKrGn+yQ4OpGPFa62XtIuNQcka1Jasc1UzvzZle
 ahphUq/ieTf5jyFmaGIiqY5DlyHQILzoE3z9EuLXjNgQj7Gq7iSc9pLimkGFd+0bPj+cfj10o6M
 9Fk6nJ/4Ga36lkeH42+32+JkTJ2T4Jn13OK3F1CdImaF3MRZsI0iyQoIg+yXh3KoIlS+m57ZJ+Q
 yLaSb0ZWF3K5SYeNsaMrbsHb11F2NhuqLNZXYcIkXwjTEIInzU0utCX0TREHpyO9+syNjCFHVWX
 EZqj4SR+0r+c+g==
X-Received: by 2002:a17:906:29db:b0:c4c:eb16:4014 with SMTP id
 a640c23a62f3a-c513a3a0107mr2978018066b.1.1796218598521; 
 Wed, 02 Dec 2026 05:36:38 -0800 (PST)
Received: from localhost ([2a09:bac6:37a8:3a1e::5ca:24])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513ae8d0dbsm1357033266b.31.2026.12.02.05.36.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:36:37 -0800 (PST)
Date: Wed, 2 Dec 2026 13:36:36 +0000
From: Matt Fleming <matt@readmodwrite.com>
To: choiniere.vincent@hydroquebec.com
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 intel-wired-lan@lists.osuosl.org, 
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Michal Kubiak <michal.kubiak@intel.com>, 
 Wojciech Drewek <wojciech.drewek@intel.com>,
 Mateusz Polchlopek <mateusz.polchlopek@intel.com>, 
 Paul Menzel <pmenzel@molgen.mpg.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 kernel-team@cloudflare.com
Subject: Re: [PATCH net v4] ice: fix Tx hang dump using stale tx_buf[0].skb
Message-ID: <awg6SPDYG8JmfzHT@matt-Precision-5490>
References: <20261112-ice-tx-hang-dump-v4-1-9125f687669b@hydroquebec.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261112-ice-tx-hang-dump-v4-1-9125f687669b@hydroquebec.com>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 12, 2026 at 01:45:56PM -0500, Vincent Choiniere via B4 Relay wrote:
> From: Vincent Choiniere <choiniere.vincent@hydroquebec.com>
> 
> ice_tx_hang_reporter_dump() always reads tx_ring->tx_buf[0].skb,
> regardless of next_to_clean. The Tx cleanup path frees the skb and
> marks the buffer empty without clearing the skb pointer, so slot 0 can
> hold a stale pointer. A NULL check alone does not cover this, and
> devlink_fmsg_dump_skb() can fault on the freed skb.
> 
> Using tx_buf[next_to_clean] alone does not fix the lifetime issues.
> The dump runs from the service task without synchronization with Tx
> cleanup or ring replacement:
> 
> - ice_clean_tx_irq() can free the skb at next_to_clean while the
>   report is being prepared. It calls napi_consume_skb() before
>   marking the buffer empty.
> - The ring saved by ice_tx_timeout() can be replaced or freed before
>   the service task runs. ethtool -G replaces the ring contents and
>   frees tx_buf and desc, while ethtool -L can free whole rings.
> 
> Record the queue index, next_to_clean and next_to_use at timeout time.
> Before reporting, take RTNL and check that the timeout was on the PF
> VSI, that the VSI is up and that the timed-out queue still maps to the
> saved ring. A freed ring can be reused for another queue, so a pointer
> match alone is not enough. Copy the descriptors and IRQ name while the
> ring storage is protected against replacement. If the check fails or
> the copy cannot be made, report only the values recorded at timeout
> time.
> 
> As before this patch, a successful snapshot shows the ring when the
> report is generated. A reset of the same queue after the timeout, for
> example by ethtool -G or an MTU change, is not detected.
> 
> Tx cleanup can still run while the ring state is copied, so do not
> dereference the skb. Retain only its pointer value in the dump and
> remove the skb contents.
> 
> Release RTNL before calling devlink_health_report(), which takes the
> devlink instance lock. Build the dump from the copied data and free
> the descriptor copy after reporting.
> 
> This leaves devlink_fmsg_dump_skb() without users; its removal is left
> to a net-next follow-up.
> 
> Observed on an E810 PF passed through to a KVM guest with Ubuntu
> kernel 7.0.0-14 (PREEMPT_RT and a local scheduler patch): a delayed
> queue IRQ led to a Tx timeout and a page fault in
> devlink_fmsg_dump_skb():
> 
>  BUG: unable to handle page fault for address: 0000000004cd0c11
>  Workqueue: ice ice_service_task [ice]
>  RIP: devlink_fmsg_dump_skb+0x2d8/0x5d0
>  Call Trace:
>   ice_tx_hang_reporter_dump+0x1ce/0x210 [ice]
>   devlink_health_do_dump+0xcc/0x190
>   devlink_health_report+0x1d7/0x260
>   ice_report_tx_hang+0x7d/0xa0 [ice]
> 
> Fixes: 2a82874a3b7b ("ice: add Tx hang devlink health reporter")
> Link: https://lore.kernel.org/all/20260327072332.130320-1-aleksandr.loktionov@intel.com/
> Cc: stable@vger.kernel.org
> Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
> Signed-off-by: Vincent Choiniere <choiniere.vincent@hydroquebec.com>

FYI we've been running this patch at Cloudflare for nearly 3 weeks and
it seems to resolve the crashes we've been seeing during tx timeout.

Tested-by: Matt Fleming <mfleming@cloudflare.com>
