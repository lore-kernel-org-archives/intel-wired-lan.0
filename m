Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E95606A6B9
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0gNMe3Mo;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwodUWz0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 17B93406BB;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6-Cl2FkMGtMT; Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 74501406A8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797239276;
	b=Y35FIQqpC4130QDmS2N2tYv756Xpgc0XjloAS5RqgAwB3GELYrTrl40/V9/ddzhv7Yx2
	 TlQwNsiD3BGEWHIQOFmCE08kovjvFHwhsX/ihVnAx3ZdmvvKY8Se/otEDC3tdmsk5FdkL
	 I4fSxX9b98o/+a5pRyVpgmqvMiGySzU2cTh1OIiJhxeNmullsu8ng3G0R1IeWUo714YRd
	 o8XXKR+pN6UcCN3vUCbeQZ5SpqHLIyz+CILQrMp5RflOXhP719ZsFP6hQmu98FgVNC2wt
	 MdeHIqUhXebcxC4OrdQnqQt6fF3H9sbLvoFxZflcGADKiJXXOVtfRBHIjX59aNFBO8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797239276;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dznkn84mASQUIzcvV8UOgtnk0vFiah/uWruLAWMYSPo=;
	b=g+RzTCHjLcoHnrSc5nyq/3BA3sBzsx35EhleDaS8uMZmwJrn/2mvU/1wXGmL6tL6WWrI
	 f+RtU+ck3Qqjy9lhit6On3iWmpBwUySkA56MD0lmc7+18MKjFoQ7stiN3YgT+yhBFX4Yt
	 BSPZBJSNv7A/8m0sNYGrI7JauQi8ShRFIzazYdUPchBQ/3Gtls7NA5tAj/xzHJ+BfrkWS
	 Du/H+0ab6fjsITeMN8GmVu4TmwZq7lmhb5NjYXEFZnRtEfDElN1RyGQ++0rDKhVaaJVH2
	 ZxdXKFY2LsKv0zzootNj2OMmbrg+pnCe00tHpABxyYmnO5H3lHwxTMjxoDnjQn1WdhQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797239276;
	bh=dznkn84mASQUIzcvV8UOgtnk0vFiah/uWruLAWMYSPo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0gNMe3Mo1sVyi+fRwDUj3WxMVrr3mOV0i+wuNUZVbpUIjCbH5n53JkVRr266YpMw6
	 NbAmVj5DBktg0dsuQyYxScb6S9JF0Hk8FixgFSOXZrKRCQ8a693KimqtdOaXW6wwqX
	 U/cbj7zq1rf95UVtnm10U1lisJblfUwPeKS7E5wZf3QpUgDp9D6bhiBlgi8B+IOJTK
	 0o+JUYQnbJz/oyurja6WUhxINuSBmDvHE79ngo6xTAXd4bZzLHnJgZgPE35FFdOv7u
	 Voh2oHd/q212blfs70QObLzhQOfLgOie2eo07izFnmCR1u/ctHt8sweIG20iJWbw9M
	 zbfDM2GxdaldA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 74501406A8;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CFB804AB
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C17D8605FA
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QekteitYUK-N for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0E13F605F5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=bwodUWz0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0E13F605F5
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CFA73412B3;
 Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1833E1F01569;
 Mon, 14 Dec 2026 09:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797239271;
 bh=dznkn84mASQUIzcvV8UOgtnk0vFiah/uWruLAWMYSPo=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=bwodUWz0nj5fkeJB1VzTCV8K0hPH8HVnNvyDyg1KVsjPPosSsC58pfeuiVUoTuOMK
 p6V/kfnwsC74CSKeeeMwzlEx2ubtsmVlJS/NXelEF1yCFsuaoDru/VIhLySWF5jaZN
 4HwRQRffSdWEx8Hw4f3fjBDkif6bu4lVD8njOKw3rSgJKVpZW2Ilfc4xlhGGNdZXb8
 xH55pBxELlVVCCIb1aQwl5iIJe90GFlIbfbEKBL2fBXlTboNFywfjkPYy2E+DVwV2T
 kIDXOeoClhcqFziQCnnABLoC9TkNr4l0PzK9ctqG5xG+rTH2yxnQPsIoxNe6FtJ09O
 4Zx11RonebhcQ==
Date: Mon, 14 Dec 2026 10:07:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Richard Cochran <richardcochran@gmail.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, stable@vger.kernel.org,
 Tony Nguyen <anthony.l.nguyen@intel.com>, 
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] ixgbe: ptp: init timecounter before registering the
 clock
Message-ID: <20261214-prophetic-granite-dog-3b4ebe@quoll>
References: <20261214082939.2497544-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214082939.2497544-1-yuanfuxie@stu.pku.edu.cn>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 14 Dec 2026 16:29:39 +0800, Yuanfu Xie wrote:
> ixgbe_ptp_init() registers the PTP clock, and thus exposes /dev/ptpN,
> before ixgbe_ptp_reset() initializes adapter->hw_cc and adapter->hw_tc.
> A process with access to the clock device that reads it in that window
> reaches timecounter_cyc2time() with tc->cc == NULL, and clock_settime()
> calls through the zero cc->read pointer.  Initialize the timecounter and
> ptp_tx_work before ptp_clock_register().
> 
> Found by static analysis; compile-tested only (no runtime test on
> hardware).
> 
> Fixes: 1a71ab24914b ("ixgbe: (PTP) refactor init, cyclecounter and reset")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Compile-tested on v7.3 (c03c1a14507d) at the object level with the
> default and W=1 configurations: no new warnings.  The patch applies
> cleanly to v7.4-rc6 (292ac9b693fa).  Not runtime-tested: the PTP clock
> is only registered on 82599/X540/X550 hardware, which is not available
> here.
> 
>  drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




