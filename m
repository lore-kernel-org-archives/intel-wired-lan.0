Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A0B606A320
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 16:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=fVoGa/FQ;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=uBFBQdyY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3860860766;
	Mon, 30 Nov 2026 16:22:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kkzBUUAXOiWn; Mon, 30 Nov 2026 16:22:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4699C6075D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796055723;
	b=nDf3B9l13+GuQuAo4S9JCzndUrpgZic91WK9i/nN3kxJMImQZTy3NLFsQTIJjPh0QVKo
	 /JKQH9nNy9QHe80ufA085A7i4gTQNdHG/3Kxp3U6dHsOOvEbQHdR4uOjA9XouTUNhzZJ9
	 nAZiS8D6fmQFKuVrlJg5hM9mP+2ReLevXQ5xMmWjZ0aBIlyVrRbu033/O2MsCv92kA+IE
	 FdBj/WOP7WJBw/HUULAEAHaaL+vZAK+i3u1oyKvGuYN9+DNsThQHYDZq/MX821JXT/cXN
	 CAua9znL3fN/z7KBrYGNjTc03mevStW0+BFLMGJfSbERiiwKyIpX2lqzkdse9jF9yuA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796055723;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:
	 X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qWvv2TqLG+DDcD+PAmBT8QsFJXn/Tm36sf/CUsjlj1E=;
	b=DSpknYa5qdmXW/qY2LImEvn1nG46c6O1vXWaai7rxg+XAWNaW0j/XtIgTer6jk5BkXHc
	 FM6W7DeNRvHRT5BEs85F543zkTYkHYAKWN0b1ugvo1++RFI/84rSVYnMTniuNRwo7ypl7
	 +lxURimkMMCVxAlv/jr5x0v4ZMF/I525Z7DFzfp3YIkfxCWZc3+SAse1NySq790HVb1fD
	 qgmG+51icaN81uhhQmau0Mk/Un7Z2l6pQJ0n9fO6DzhB7tv/QZiXB/E2kspbRs2qdFDS0
	 A/JR5f1G0x4sN1KnkDZeiy0bLNz0gm+BUHwcjwYQ4LCLFKB7KywkyITwes3Ty6zslFA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796055723;
	bh=qWvv2TqLG+DDcD+PAmBT8QsFJXn/Tm36sf/CUsjlj1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fVoGa/FQdulLnxXlf4zomZPwJwhxC12BUOjq+7tyLxExtaVR2LPQCnB1jcqBgU1L2
	 WHonUgjrDdP0lpeysvj2Z5g6b69+EHIjaCgx/aTQ0vK2dmHJPsZvPemQYlGJ/sWEVn
	 xXFDQfGDWFsCf4iH8ol26bpgQBGF88J2cqIzH4Vh7wq9pExHYTnX3k9jE3Ew1bPXFE
	 JiZeMtivF78VLL3POHVcdZ79wg2Dkd5Y5U/kppe7y2X2sqmdtCqK3F6r0R6pn0eb5x
	 RRH1KDFR7Ydlujvv6+uX67+0WnHIFVld/ZnbERsmynwHkc4PzhE+XuShsDTvkcfrOu
	 nC22q56AttZNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4699C6075D;
	Mon, 30 Nov 2026 16:22:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 551C31C9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 26 Nov 2026 02:43:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5286A400CB
 for <intel-wired-lan@lists.osuosl.org>; Thu, 26 Nov 2026 02:43:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z6eFE1f7uP6b for <intel-wired-lan@lists.osuosl.org>;
 Thu, 26 Nov 2026 02:43:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9ADD94008A
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=111.22.67.135
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=111.22.67.135;
 helo=cmccmta2.chinamobile.com; envelope-from=guohongyu@cmss.chinamobile.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=cmss.chinamobile.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com
 header.a=rsa-sha256 header.s=default header.b=uBFBQdyY
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com
 [111.22.67.135])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9ADD94008A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 26 Nov 2026 02:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cmss.chinamobile.com; s=default; l=0;
 h=from:subject:message-id:to:cc:mime-version;
 bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
 b=uBFBQdyY7eeGvDEu1EHoA1sjznvuGZOpp8m2I05L7s20Nh08C8d+h54fqvCSFGhYBYfhxEs9+0Ogi
 1YNKda2Efa8cC1/xnVTqSCo986gvMZo7O6ZLhGbZ1yAjyAWVwQnNed2YQ4OoJ+6RN4E9C5Tp5sZNgB
 wtzeGsSOKVMtpAvk=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
 by rmmx-syy-dmz-app07-12007 (RichMail) with SMTP id 2ee76b079cbf608-578f6;
 Thu, 26 Nov 2026 10:43:11 +0800 (CST)
X-RM-TRANSID: 2ee76b079cbf608-578f6
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from localhost.localdomain (unknown[223.112.32.189])
 by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b079cbece4-595b9;
 Thu, 26 Nov 2026 10:43:11 +0800 (CST)
X-RM-TRANSID: 2ee36b079cbece4-595b9
From: guohongyu <guohongyu@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 alan.brady@intel.com, stable@vger.kernel.org, 13057616121@163.com
Subject: Re: [PATCH] idpf: fix vport_id used as array index in MAC filter
 async handler
Date: Thu, 26 Nov 2026 10:35:54 +0800
Message-ID: <20261126023554.236227-1-guohongyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179565949384.3294.6218603099017752049@kernel.org>
References: <179565949384.3294.6218603099017752049@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 16:22:00 +0000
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Answers to the three questions:

- How the issue was discovered: manual code inspection.  The handler
was found during a code audit of the idpf virtchnl receive paths;
the bug is visible by reading the function: it resolves the vport
with idpf_vid_to_vport() and then does not use it, indexing
vport_config[] with the raw vport_id instead, unlike every other
call site in the driver.

- Whether the issue was actually triggered: no, it is not proven at
runtime.  The out-of-bounds path requires a control plane that hands
out a vport id not smaller than num_max_vports and then reports a
failing ADD/DEL_MAC_ADDR status for it; no hardware was available to
exercise this, so the issue is theoretical, found by inspection.

- Testing: no real hardware available.  The change is a one-line
substitution of an array index; it was compile-tested with
CONFIG_IDPF=m (x86_64, gcc 12), builds without new warnings.

Thanks.


