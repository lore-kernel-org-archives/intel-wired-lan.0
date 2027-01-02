Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D041606A685
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 16:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=PtIDLYPL;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JscElu0m
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 17319605F1;
	Sat,  2 Jan 2027 16:30:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JtWHbEMaQa-M; Sat,  2 Jan 2027 16:30:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6C9C7605ED
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798907423;
	b=kdbjiilPggaSpF4CbCSV+OMg08Y8BTBxQu2XQItLZDiyrc4Vu2bLlzVLt/SQSljbEoEF
	 vQy1dggEzuKfev2fzd+/2m2Ymo2+uVuse5hgmRsib4i4H7mBVh9x8n7emP4Qa6Nv7R4sY
	 i2EAldqB28WYakSN1pqu2badqDS17aJlo4P8Chpl0N7N1kIOTeF5d+Hq2GeB9RkKmZkNu
	 u51kPcQCmyNW1Xcoiajz0uhH59vN2S828/QuJ6Gq7X1l+kP1mt/BKAh4vjhxFNEQ843RQ
	 yo7a6N7yr0oAWjUHrnSwgMc4n6QtHxL0vbIU25GmHHkk2Z2WNE43JoL1yxdwQyvYaIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798907423;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MT1Y3alCrzWP9mjgn+cI5TuEtCKMPHjOvncLSqyQiHE=;
	b=IRBSuNr3vZKGkdMjw3QN96vcU71Tuv9EpqywSgT6N0EyrQ6qLclwYxPKC6Nw9VmLEV7m
	 gLMiJKKOFq0ZmTpUFiD+3lzIAMOtjPqeNdbkIdi2eANKX80yjLpELiAKckvtqxLoyb/3x
	 dUtPpL8PY91TPNCTbNhgflX8U2x/qeKsYmIAxexA+ZNm6BNvJTLT+5KuSCUhaOlT4b0c1
	 e3hDIWzYAsxW4KqHY4D93kEWMANjl1m+bg/WodY3uNTIPgTfU621GxvZ73OJLH4k0Qj5V
	 WwmFFbhSv/GRmNKTn+oi5QgR5wIGyLa6R46yhgX4bifmtF0k2qDOznDRkjT2SRt+k8A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798907423;
	bh=MT1Y3alCrzWP9mjgn+cI5TuEtCKMPHjOvncLSqyQiHE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PtIDLYPLOYNvYar1IIrW6rgb+hvvlgd9hkAjMQRrt602tErNCTIG1BD3SIk7A+5Gj
	 e4xDR8LVuyXhS90nABr8eYU+WL8vsMAGbzaDIjqmYPyVa8S45K1Jk3YEDKfvN2RaUx
	 IeALqcPH8QN73KAoK/A++OGm2UarGE7+0uB0kkERaayKE7yTULK4CZfqnKa4tmRBOW
	 /nvW7kR1Z4mSoZZP9w5oR3UKsOlSMFyeK+zo6KBOAi+GrxQTol2eBq7aCkzP7itUs+
	 q5CwfHzVOUo0DUC9B59Funz0xk5PoNmE3pHtUWPXSU+mhXVgvOi+3JsXfK0I6fF7gt
	 +iE6o5INWHncQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6C9C7605ED;
	Sat,  2 Jan 2027 16:30:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 609CB2DC
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 16:30:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 46612400AA
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 16:30:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TohorPd98Rkj for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 16:30:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9702940073
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashal@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=JscElu0m
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9702940073
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 16:30:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 13FFE61192;
 Sat,  2 Jan 2027 16:30:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A9D91F000C4;
 Sat,  2 Jan 2027 16:30:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798907416;
 bh=MT1Y3alCrzWP9mjgn+cI5TuEtCKMPHjOvncLSqyQiHE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=JscElu0mWhapuJfbwbKINlN/OGRv0BzsuV7mSynugnqrOvtPijmd2fJvWn5GuHHLz
 Rg+5piaNzwOaTcG/0HyaZmVM7qaeizYO0l0HDmqlngNag6jN3DZkn3nHHVVMLyZNO9
 b9kXSrYefiyLvek6675aUGApkhUjrPI5kXT1R4YxhjL3rypfNnTx4NZG2HDBiKfHf2
 FvN1EgErtJu8qw9fbTyt8oLTqh//EOWHrLENsC69EwcN7MTCETnptwEzBMTnJnoF/v
 ym6rOoQPjdzJ4VeSwoFn8K0Nz4AAEjiTVG0yinaxXLUhUvu0uRV8JX5did2o/WIXBZ
 y6cjBTw81TI1w==
From: Sasha Levin <sashal@kernel.org>
To: Robert Kolchmeyer <rkolchmeyer@google.com>, stable@vger.kernel.org,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
 Pavan Kumar Linga <pavan.kumar.linga@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Joshua Hay <joshua.a.hay@intel.com>,
 Emil Tantilov <emil.s.tantilov@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Kevin Berry <kpberry@google.com>, Brian Vazquez <brianvv@google.com>,
 Madhu Chittim <madhu.chittim@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Samuel Salin <Samuel.salin@intel.com>
Subject: Re: [PATCH 6.18] idpf: avoid calling get_rx_ptypes for each vport
Date: Sat,  2 Jan 2027 11:29:56 -0500
Message-ID: <2027-01-01-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230182504.1117948-1-rkolchmeyer@google.com>
References: <20261230182504.1117948-1-rkolchmeyer@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 10:25:02AM -0800, Robert Kolchmeyer wrote:
> commit 822cd0923344f03bb568f8a675fd1b955f9e858c upstream.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
