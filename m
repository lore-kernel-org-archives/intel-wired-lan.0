Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6CC606A325
	for <intel-wired-lan@archiver.kernel.org>; Sun, 20 Dec 2026 11:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=A9l3q/j3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAKh6ZjL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5F2960624;
	Sun, 20 Dec 2026 11:21:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IXLxM5Y6oesr; Sun, 20 Dec 2026 11:21:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 163FF6063A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797765671;
	b=FxVVtb+Em9PYb/cVurbNmEnw/fJVQYjrwSd8Qt1v1l9YIYwyr1FPIP/uL6KXiY0hY6bJ
	 K3k03RTieuVkRUXxeaKhyZMbcb0/hwHiEDLhGb2E9upi9LlWdmAeiSP9PCs0+xcHtWL2R
	 M5hBShoNYiUOG1QM4Ex5Xaa2d8vcFhRakpmgjQ2JBpLXElW+kDZZWTws5+cVbR2+QmVMy
	 cJ93F45M8XY4LXskU3w3QTYyYmzWNbKqtJpCT82Dv8Sj75zIRQRRykMi4w1bwJybKEgmU
	 bRHVNtvj1rpVqCM2lyeVG+GjXWCIWEL9Ocfrj/MUxW+ClGqDoW5fugwHtemeZoDEApA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797765671;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=6RNhJyxCU3rCfMW91/YBUMlwXTJ4rOLkSrk8Qp5/BIY=;
	b=oIC9i+FM9h0OBuE1qgpqx2nVAJ5vUu0IiJaBJJzZv+TsDcwio69mSqwaDX0qb5cdbuNX
	 4Wwg88eefAYGEst5t8AKi6jDeoZV92C7G+lrXNB2ptoOFEssPbipR5j3r6toy27Cng/+0
	 uKWIGwxsMnyboHiXWMWIP3M/S3q0rRLfMB6HWayea8AgJCGKBI1u8r7M+91QmaS7YTmYP
	 bwII8QqGdTzaE4npj4uVNbeC8ElExxegvoHT9za+g1LmVBj05ZbVkvLVotum7uozqVd9E
	 GeaS/K3Fc0SbtS14aaBQRBxIX+chs39pXlt/2JhBEJVzm1wHEtt8DniO53bWpNPaN9Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dAKh6ZjL;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797765671;
	bh=6RNhJyxCU3rCfMW91/YBUMlwXTJ4rOLkSrk8Qp5/BIY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=A9l3q/j3YCm3LqokkSkKjbV5s/kTBE/AcMkB/9jpp8UylnQHYf/yRv7bBtAsG9un0
	 qR4Tazg91K8SFD+sBPOll2OW3KFroc7qFl5E33jjIwOm7x+zA6iXO7uhxgto5p01/s
	 xwjBc4FVqR9OYGHnHTaWZrVqNWQDTt38IFa+CX05+NFDGJLqQFwG0OIxsMEGbTHKDC
	 5s3s9P+D6d/kqgWf01l5o13XUtafmaLm/0xlaAO99iu6s5MUGOmNIt/AkwX2cjLnmt
	 003o0w4e6lab/GoAQ0l+MtyrOb2nWCpipdYxicn+UAKY1iAlvOl1o1DvoOiT0p5AWc
	 E/+b3JMYWb3Dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 163FF6063A;
	Sun, 20 Dec 2026 11:21:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D85BAD32
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 11:21:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BEF236063A
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 11:21:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wovQ2qlhFFxp for <intel-wired-lan@lists.osuosl.org>;
 Sun, 20 Dec 2026 11:21:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1B46460639
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=leon@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=dAKh6ZjL
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1B46460639
 for <intel-wired-lan@lists.osuosl.org>; Sun, 20 Dec 2026 11:21:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9C6CE600F4;
 Sun, 20 Dec 2026 11:21:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A14781F000D9;
 Sun, 20 Dec 2026 11:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797765667;
 bh=6RNhJyxCU3rCfMW91/YBUMlwXTJ4rOLkSrk8Qp5/BIY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=dAKh6ZjL2e/QeLJ79kH54KrYOh4/tqCJavcqXxYxBBEvlJfm262/glugYlNIMPGl+
 XNNL9haZ2t8sSy4AWt7/RdZ6aADxn+inWJR1zFuEtUXf0eSzPz4uqXNmTimvm0zTFQ
 /zjoOMq2XTovkqqUJdwV76aVx6ekoyY2nwY2Z4pEhKns9CY0grgcLnMIwQzL5vrG/a
 ysEGWlzl+ZSaknd9kkrJol2hB4b4YKH+5l4QxpMSH8HTUiod9pqa2FepZRhb9wsRWJ
 lcvOp43YhZFj1gSyP4yVjwrG88RzkMh8s/VCBQQn+xobnGzAuLnuRuXunNAWkTSJYV
 refHhYb11l6QQ==
Date: Sun, 20 Dec 2026 13:21:02 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Jacob Moroni <jmoroni@google.com>
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, jgg@ziepe.ca,
 tatyana.e.nikolova@intel.com, emil.s.tantilov@intel.com,
 jay.bhat@intel.com, joshua.a.hay@intel.com, madhu.chittim@intel.com,
 brianvv@google.com
Subject: Re: [PATCH iwl-net v3 0/3] idpf, RDMA/irdma: Wait for device reset
 before releasing memory
Message-ID: <20261220112102.GE21659@unreal>
References: <20261214234204.3449583-1-jmoroni@google.com>
 <20261217142100.GZ32164@unreal>
 <CAHYDg1QgmBzVJbaCE7TENoNAMASJTVG8YKwoDc4OnnEbBa6FKQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAHYDg1QgmBzVJbaCE7TENoNAMASJTVG8YKwoDc4OnnEbBa6FKQ@mail.gmail.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 11:06:02AM -0500, Jacob Moroni wrote:
> > Please don't target RDMA patches or series at mailing lists outside the RDMA
> > lists. CC them or add them to the To line instead.
> >
> > Thanks
> 
> Okay, will do, thanks. I was curious how to handle this since the irdma
> patches depend on the idpf patch. The idpf patch could go in by itself
> and would still be an improvement, but the new events it sends would
> have no consumer until the irdma patches land.
> 
> One complication: the idpf patch depends on idpf fixes that are not in
> the rdma tree yet, so the series does not apply there today.
> 
> Just to confirm: should I keep it as one series targeted at linux-rdma
> with iwl on Cc? Or should I split it, send the idpf patch to iwl-net,
> and send the irdma patches to linux-rdma once the idpf patch lands
> there?

We can use the same approach as we do for the mlx5 shared code. We choose the
target tree based on the scope of the feature: either rdma-next or net-next.
For RDMA patches, we send the entire series, marking the shared patches for
mlx5-next and the remaining patches for rdma-next. The mlx5-next patches go
into a separate immutable branch based on a common -rcX, which is then pulled
into both subsystems. The remaining patches are applied directly by the
respective subsystems.

I can do the same for you, as long as you clearly ask me to do so :)

Thanks

> 
> Thanks,
> Jake
