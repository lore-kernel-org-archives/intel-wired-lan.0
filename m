Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD58B606A690
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 16:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CdEI6BET;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qe1mifLy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9C6014058C;
	Wed,  9 Dec 2026 16:53:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TiZCpW59JnyV; Wed,  9 Dec 2026 16:53:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D70A140582
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796835215;
	b=K0GtWjgntjz6OKNHc4oDvHGCUnmztK4qc3pKx5ls3k2U5c6papsxRCamBLV9CLPepw70
	 F5RHe0XBpAvTE0PsPnuXTtUhIZYEu2ULaVYSvc6E5+oQ/nl1qP7kp/ZE8XzQnrxbxIgKV
	 wijP+P5At4EZ07zNCDiImXxUSo+W8fwU5yBMDEIzbU1fL8jL9CzOrSNDuOsqtCCqpxgZY
	 Y1mYIOYQo1ov8QBHL2dsifzDsIIQoyFd8BEGlGZ43gjxePXAaNLPNmVFILOxpvmClAuge
	 CS/ef7hXeaIPviDuSA+fcb6rNSIkDK2K85E0Q9+Z4Weg8f65ydQEqlm/JHnLIC8j6SQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796835215;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=VIeS5FoMRw7tUMD95EQK2CeL2DnNCfK8nYDTRKwJa0WdWaIWbk7B+AFjIoO5RJB0GOr8
	 tnVTtKvWs2juqjOkzlWq5aNWnkS79i+txO6nwzhoyLM0SCUQn2tWWOqiYbhWiW5OZZqyh
	 UHmDn0OapGoHX0sv9ggJnFss3bC2L1S68wXE+uhJJ5JjmFV2wpXrpJGfppIAFKpvHLcjU
	 3+kQhnm5vrJdaXSkcAKVHYmEBuFi8zXjyf5j1+u1R95vHsQdLlM3u13KBbg/dJHtSumpv
	 yggtr8+zRPzko/EWcxsLcw90/4/4eXhMVR9ZYn9g68uYwbXdHxaUCnXRm6d4m/UTqRw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796835215;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CdEI6BETBuNAW63BWpaEb/0HtpnjHbwFlk5USLv4h3qZCsDPdd9QOxbtohobiWyim
	 j+QD2wkLkc1KzXsFGu+IwJi2AHhVZHNqgT/C0uxo16PD61DDdTCqQUhRZW/YvnJPbP
	 Codyz36rzacTDQDbAq8ZDa8Cu8ShgvHybU145wjM88ZulF4S9oH2AcWY98Wt+OJjw7
	 u3rcgLMEMYjsy0C65b6D9YbfWINbypedJ8lGjZtxdgN79teqFmx0U3yKvCbMfGW58X
	 zvATZUFli/hcFenuHO5r+GC6mlKLAto7gZ350DZt7bTgkrrXMVDELlHVyfdvzNmQjc
	 bkT2rGvj5SKfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D70A140582;
	Wed,  9 Dec 2026 16:53:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BFFBD9E2
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 16:53:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B1F8F606CF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 16:53:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9qwBcgLt_Vb8 for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 16:53:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0E3E260685
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Qe1mifLy
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0E3E260685
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 16:53:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 96E894363B;
 Wed,  9 Dec 2026 16:53:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72E911F00936;
 Wed,  9 Dec 2026 16:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796835211;
 bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Qe1mifLyKcYVQx/17sZMSnwVEU1Qe6jh8m90W7x9DvFlM2wKe1wll8n2U/HgVwYQs
 k6rFDYf++HgKy8/NPg0m0u6J6XHSokDc4uIYKB6b26SmDougPoE0hAxxfNGixh6x85
 svFcrMr8oFSoG4PSu+UinYI9Tfaa3Gq6F0MHkhpr4ij2+Nv7oGUE8vPGIN21IIjxLh
 fmcgyeIVtSuHuLmAeZnW/TRmrjZvXfsO/Qka+kDNq5xMd8av20Vd7ZzSMOiljUj3Yi
 g4fbl2EiMs5kauUsZ00vyzVRUYrSYeCaO9HReRlmFOMbVG9kZYCJGTx2X72653jeyt
 bTyfjN+9DafeQ==
From: netdev-bot+sinfo@kernel.org
To: Brian Vazquez <brianvv@google.com>
Cc: Brian Vazquez <brianvv.kernel@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Pavan Kumar Linga <pavan.kumar.linga@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Madhu Chittim <madhu.chittim@intel.com>, Joshua Hay <joshua.a.hay@intel.com>, 
 linux-kernel@vger.kernel.org, David Decotigny <decot@google.com>,
 Li Li <boolli@google.com>, Emil Tantilov <emil.s.tantilov@intel.com>
Subject: Re: [PATCH iwl-net] idpf: add read memory barrier when checking Tx
 completion descriptor
Date: Wed, 09 Dec 2026 16:53:29 +0000
Message-ID: <179683520995.3307.16552705368429260373@kernel.org>
In-Reply-To: <20261209164955.540174-1-brianvv@google.com>
References: <20261209164955.540174-1-brianvv@google.com>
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
