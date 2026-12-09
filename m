Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1833B606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 03:09:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=AOZ7ZxnI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4uiI0ad
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DC9B460AD3;
	Wed,  9 Dec 2026 03:08:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c3t-hrScZnk1; Wed,  9 Dec 2026 03:08:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BBD2B60AB0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796785738;
	b=Ws/sXpO45KE+KEmvtory3rDwI/K9E2XmC5aTb6PE1W3so5R2nByYjdsY25w9uuG6F377
	 liqD109prBujMTzyU+iJTGZbYcwgq8MrNy8yWMj4xBLwGuCv9hIVs7mtei62rBmdCaAv3
	 iL/dwSEiteSMySy0uEYdsHnto28Xw85iNG5npGmHvLthl/YhJ0lqOaDjr0Y3B6WrQaETK
	 3zF4jR5o5QkLaKLNEeiOBHxFpKmIwtrlKoRE/cJdNSsEO81rsE7c9n0+JiqrrZo7Q9QTx
	 XAqM2xTIIRs2K7x5nyFPfa5D7nAS0uQ+K+L5V74ksV00vyvV6mLGzvL7gEL17Zo7rCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796785738;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=r6Lrv/F38UIgA2Wl8aDDl2w3YJsVY7QCNLTqNI5/2kGKuqmFSudanh4P13MsrMprrTPa
	 czqaneCtt9lvSQH8T1Bet5O67CnxB3s7pwVeVcOfYtSj2Y4lvjuzAMYsahSQLDiv3o4MU
	 CPBgV4mYpolHImZByvDFyvgnhOH2VlvSbd3UxNL0acs+hziPmB914PPMW11ifa/mkicne
	 A4UxszVhNPljwpLAMHys4axovsjwv/iIahJ/m/osHIbTfTjVI/Ht/Sv9bwbKV9ZIo3lkb
	 AtmBSp0CcAHYMAJewCY486YW5O+Z1mWDxJuTkYNnwMViarit4vTg4M9n7Ga02PmSG8g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4uiI0ad;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796785738;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AOZ7ZxnIA2YwBRUor04iFYLs8iWbLW6I35MZI9UkR2NHiwB9LGDvFCRVUGeYn2URt
	 Y2mgVm0z+HRmHqjTN8wrvaF1lzjvkB+0Sv6woknbWhatm4sZ8uwwrb/NAjZzyaVDTM
	 ohH4v5x1qt+eCKrqzKM1nFkzTSa+UGOXJmiwqcvRfoSOzEoiXYmq+msvGUxGuvfJiL
	 MoQo1cpE6AesXd2tgKLk8enhqLFsKgzRNXa+VIjlbcAFXk+Jgyez8LpzL9Ch5ZEuo6
	 EaDWd+FRdfQZVRC3vAaNXz/Hnn7xVRKVp9WU8VATDpp05i9zwZGDjmgHGyxN+6/ygY
	 kXn9fFIgN9alg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBD2B60AB0;
	Wed,  9 Dec 2026 03:08:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5CE1B1BF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 03:08:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 427E860AB0
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 03:08:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LYaDrE9bkiGh for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 03:08:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 77E5F60A9B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Q4uiI0ad
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 77E5F60A9B
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 03:08:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AF84261B59;
 Wed,  9 Dec 2026 03:08:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38C951F00A13;
 Wed,  9 Dec 2026 03:08:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796785733;
 bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Q4uiI0adoHtSTj7XzEjOH/XhNMn6Edtd2b11IOlFYufsGOpK5ZhZnJmfCB2XwLM0f
 P9Y+0hPElTSDdztWOIxi5ikfaOWxpRQboavWwZI2WO6AbWZMIJD8l3XJPnmSbRVci2
 YpuipwXNx4/ugnXMaWp1mE0j0VcP08IISqk36No1BIv4iX7T05LhfgS9Uqt6PK+RHI
 QtVafHE9Z4G8yutFTL6tKze1cn9E2z4+Zf7qh38g9nx35LfE8qygdF3fV5RJc5xQaK
 kgqkysuMzlAYXzoKB1ZMCVF0sN334X86dcQWBhh4j++a89owQSHX2FHNqKl0ORClon
 s+4yrAhYR/s+g==
From: netdev-bot+sinfo@kernel.org
To: Jacob Moroni <jmoroni@google.com>
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 jgg@ziepe.ca, leon@kernel.org, tatyana.e.nikolova@intel.com,
 emil.s.tantilov@intel.com, jay.bhat@intel.com, joshua.a.hay@intel.com,
 madhu.chittim@intel.com, mustafa.ismail@intel.com
Subject: Re: [PATCH iwl-net 0/3] idpf, RDMA/irdma: Wait for device reset
 before releasing memory
Date: Wed, 09 Dec 2026 03:08:51 +0000
Message-ID: <179678573172.3307.6641439361327020066@kernel.org>
In-Reply-To: <20261209030522.1257086-1-jmoroni@google.com>
References: <20261209030522.1257086-1-jmoroni@google.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
