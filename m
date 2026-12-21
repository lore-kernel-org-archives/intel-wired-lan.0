Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157A6606A31A
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 16:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=bljcN1ex;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/oR526H
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DB7C280D77;
	Mon, 21 Dec 2026 16:59:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2iW6d5Z2Ja1D; Mon, 21 Dec 2026 16:59:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 092F780D6F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797872373;
	b=ePuOzidQmK16dzKt3Y8DTPG5brCab8403tYQJ40YltL5J2X6DAqw7Sf97bcsaJmrZGDa
	 ghv8LNh3mCqJqKEj35kLoF75O/dqRGTvGCSXzq4eMXaDNb+pxTIaEBC54HEnA2DFthl3H
	 SbedCnbnHihV4CZ2/0P2aDfSSj5AHvDFX2B4LI2w9kRpU8K5TZHHlMxsvp9TMlpFKx4wc
	 KAHLwqXqI48bcchIYiZ7ceQPDK4jzsVbTgfgHo9XI0hSTnlSMrysTx7O4gJb/ypGZCytN
	 zGsEeQO8bRhFvEizXi5APot9KLdU+BAW1HGy1HQDJzICcaYdb0FRj8LT7qHTjm+RfFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797872373;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 In-Reply-To:References:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=llikqBeLlpcAEEXXsAnhWhBjQ1aiW/lO+BTzEniU+sw=;
	b=bpyVEuSRRM0pkjEb4bvtSMrIIqti7GZH4UrDjgit8zg4v58lIgrj/G6FeTNgZXLUJkuV
	 B0/l/HEgroXFerT+HDjdv9SXzTXOd9CXfrlL64SSXTgkHeCaeCJSdfaO+ABe1/XpL1Owv
	 P3zMe85pIYZ+w5DQOYrqFLZ2wVIJ7Fc1qRfYp2+StycSpZ1gSUpsUBTuVCndGS0zun2sr
	 2XD1XZvN6kmy3BgPEtdbb4f0THeD+eJB8A0CQOnJOTVsauGDSuPwQFKds2JngSuSYKz2E
	 9+zd22irPTZlbvbxO7Lv5UQweYLvQBRRJhNmhQq4BxknIPfUoGwYuH5nb9pSGgYvLUQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797872373;
	bh=llikqBeLlpcAEEXXsAnhWhBjQ1aiW/lO+BTzEniU+sw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bljcN1ex/Nw+t37czehsHhXbUMM19m3TTjINtM1w4z+LCnWm8Z1Qa8ciLVAkOVKsb
	 T2AKbIgQvN0j2w6SM6lqAhR6e+5fAPJhlSmR+/VbT43Lew4nS+txCowdoKfWqWEtfr
	 mzDzM7CTfQCfRIFRsLi0cawe2lyxwzJAphUoHwrPCRlwFXa/zpfMcZut80cteuR9DS
	 bBH2Vq80QK7gBwaULa/9ZrjQrNtTYiW7eA4Axt9ArxiQA2RtoFGvDhphSBJpzdK6k1
	 T5RkoXSSLNpN1QbIfM70OHZAtSI7hJu2J2/3rotkAOxSkXoYnzpnpeEwLR53iMtMuo
	 Ue+XVw3UukkiA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 092F780D6F;
	Mon, 21 Dec 2026 16:59:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 48359F3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 16:59:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3A03C4054C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 16:59:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xHsu6zRE6DI6 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 16:59:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F37CE40535
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::535"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::535; helo=mail-ed1-x535.google.com;
 envelope-from=cldlss@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=s/oR526H
Received: from mail-ed1-x535.google.com (mail-ed1-x535.google.com
 [IPv6:2a00:1450:4864:20::535])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F37CE40535
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 16:59:30 +0000 (UTC)
Received: by mail-ed1-x535.google.com with SMTP id
 4fb4d7f45d1cf-6ceed510723so1979655a12.0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 08:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797872369; x=1798477169; darn=lists.osuosl.org;
 h=references:in-reply-to:content-transfer-encoding:content-type
 :mime-version:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=llikqBeLlpcAEEXXsAnhWhBjQ1aiW/lO+BTzEniU+sw=;
 b=s/oR526HXZigSmaL/TelToSF5SYnYlPEpecC9jUse5/o9hD621QccUWmNLTFCYIZyI
 1e1GO5CIwlz96wO1+qLSnYgPG3SkHNm/RsX0UMvZ2tZc0JEzx5m9PFmIGbwbznGTLzJF
 twh3w9GH80p6ZcJi0ipVDzB5Ai10Ur6qTsgdONd9ybuSO5sTFG1p+BE/L669RZQuowLl
 NORYEDcCtVLs1vk4aFYj49Qihjmirps4dxwFD/RWOBIl0r1cpW+a0AsCMYdpzRMlEqhG
 haQqudpKyEWHLvuSTZOae9o8hfcuOIDDJjMtF4dqeNMaQ4P0OdJLoXrXXEkIn2Uu0/j9
 u29w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797872369; x=1798477169;
 h=references:in-reply-to:content-transfer-encoding:content-type
 :mime-version:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=llikqBeLlpcAEEXXsAnhWhBjQ1aiW/lO+BTzEniU+sw=;
 b=H9APys/gJQkUtkyI3ts4WSg3t4jFyHgc8J75Ltk3hL6Bhe8+HPT783KCJulkuh0PlL
 zlED5At9UADEibcKXVpL954j6Jmz+C1yQtFPGrxE/8atKBiQNkZnClVqJFMtUyN4uFMK
 2zyf1DZ9M7rgtSDDbAyNra4s1oXtdveXj9e6d3DWkOtgL+eJkOUsgXl1vAWkKUwnN1DX
 E5EFbfi4GzdWI7pdfDMHKz2sJu8ChLrVXfvpst3vlSi3ExZgHOeFcnLKQpOkpIvTqYlD
 O0jslZXpv7hgurnzHdXAqj0I7Hee0D4PzvUX9agqDDMaZcOvPyUwnWz6mjCp68dRUrLg
 jF/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF69Wb32EdDviBP/CLqjXQ3Yhb+IRYNwa8tHQO8WSHMkWmflJmyOR++0H0DAe4JuNWNJsbLSoQyE9NWHKBzsJA=@lists.osuosl.org
X-Gm-Message-State: AB4q+uG+dMNSITHhY9nqZ4epgoXu1lUNDM1LgT75kkmp0KID5HiEo/Xv
 0/qhAip3CwC9li2+qsgeZoZ7swbRpGHaQ8pdu93oFAyYrYnQ2776i53l
X-Gm-Gg: AZFdTZdmq0oHZ8AuDHw6+/O3KKM9eKhwMtoMl+7pvz3Sz5t6zULG9CAwrYkNCaYL/a+
 P+r8sbvZoOWlhDjn+qn8y6OWuj7I9I1BXiZ8JzaaTRdXGeOs3zeArbbBkzp5B0KY73uC3uI6ekW
 W9DhlQH9TsI73/+92DfRFdGMypVvdQ5xPqaS7cyqVVK/d+kYCwVX3RsZDSMRjQgOfMhboapybba
 65Df6/Eoz01wStZODeBt07gqUcT/H7z0fgqFoIgzwQGjmsNTXp9CnVNBahFaoNG+oXCWKDT/1iV
 4J/AcgKIEtukTAmD/ZnPR8Aq9nzlHk5plRgkwLgkJmiJDSYIkzt1QO8wFpS4prxcTQUxuziWtqv
 Ah4o89PRXS+y8YdHRs+zc14MT0SrZ7zhf7CkY9iueLIwXJxjsN2kL1LXWINr7Xo1MFMrNmWN9fo
 U54+Fmb7kRDoyQtRsa45X+iLi2ByIwhksMd1qTDtu3pF2hU19EvdyuPgHPnW9JnT8KV23cJcwu9
 KcGNwW6OzNjPePnpdDrglRjinzEYOzD1MFL7oYHwlSj1eLNWmpqcl/fg7yEMRNaRLSd26t4MEb7
 COoFIKNRQb+6Ljo+L8iMEJmJgkQQbAPza88G3QEk7tw=
X-Received: by 2002:a05:6402:1f46:b0:6bc:6c5c:c786 with SMTP id
 4fb4d7f45d1cf-6ce6449751fmr3926578a12.37.1797872368578; 
 Mon, 21 Dec 2026 08:59:28 -0800 (PST)
Received: from gmail.com ([79.137.174.228]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce43f60b14sm2108017a12.10.2026.12.21.08.59.24
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 21 Dec 2026 08:59:27 -0800 (PST)
From: Alexander Lopintsev <cldlss@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, marcin.szycik@linux.intel.com
Subject: Re: [PATCH net v4] iavf: restore queues after failed VF reset
Date: Mon, 21 Dec 2026 19:59:15 +0300
Message-ID: <179787235520.19620.2560762793775113396.iavf-v4-dec14-reply@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
In-Reply-To: <179724193681.3136.12221060246406022047@kernel.org>
References: <179689058943.98344.10263372273141815599.iavf-v4@gmail.com>
 <179724193681.3136.12221060246406022047@kernel.org>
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 09:52:16 +0000, netdev-bot+sashiko@kernel.org wrote:
> Would splitting them into separate patches make review and backporting
> easier?

Yes. Please hold off on v4. I propose sending v5 as a series of
three patches.

1. Restore the NAPI IRQ binding after a successful IRQ request.
2. Prevent ndo_open from freeing IRQs twice when a request fails.
3. Restart the queues after VF reinitialization when the netdev
   still has IFF_UP set but the driver is in __IAVF_DOWN.

Both IRQ fixes are already in v4. They make it safe to retry a
failed queue start. I'd keep only the MAC changes needed for
recovery in the third patch. That patch also needs the resume
change so finish_config can't start queues before the resume reset.

> Would it make sense to move this into its own patch with a Fixes: tag for
> b0ca7dc0e70e?

Yes. I'd use that tag for the first patch. It also fixes the lost
NAPI IRQ binding after a normal close/open.

> Should iavf_reset_step() follow the same unwind ownership rule?

Yes. If Admin Queue initialization fails on a running VF, reset_err
must free the old traffic IRQs. If we rebuild the interrupt scheme,
we've already freed them. The request helper also cleans up after a
partial failure. The extra free in reset_err predates v4. I'd leave
it out of this series.

If the IRQ request fails during automatic restart,
iavf_start_queues() returns the error to iavf_finish_config().
This path never reaches reset_err.

> Can this make the PF see a DEL for an address it never installed?

Yes. In v4, cancelling an unsent ADD leaves a DEL queued. On i40e
that DEL can stop the PF from processing the rest of the batch.

My local version drops cancelled EXTRA entries we never sent, even
across a reset. If we don't know whether the PF installed an address,
we send its DEL separately.

> Does the ndo_set_mac rollback also undo this restore for UC/MC entries,
> not just the primary?

Yes. In my Dec 11 change [1], the sender queues the other addresses
for retry. But local rollback can still delete new UC/MC entries
that the stack considers synced. My mixed-batch tests covered
entries the PF had already acknowledged.

I'd undo only the primary MAC change and keep the pending UC/MC
entries.

> While an ADD send keeps failing locally, is every later pending
> aq_required command starved, with the watchdog polling only every
> 2 seconds?

DEL and queue setup can wait indefinitely. Stats can wake the
watchdog early, but ADD still takes priority. I'd delay only the
failed ADD so independent AQ commands can run.

For queue starts, I've reconsidered the fixed two-second delay in
v4. Each attempt can allocate rings and synchronize IRQs under RTNL.
I'd use exponential backoff as the networking core does for RX
mode [2] and limit repeated error messages.

I'd try immediately, then wait 2, 4, 8, 16 and 32 seconds between
attempts. RX mode stops after four retries. I'd keep trying every
32 seconds so the VF can recover when resources become available.

> Does this recovery path ever restore the VLAN and cloud filters that
> iavf_disable_vf() removed?

No. I checked what happens after iavf_disable_vf().

- The driver deletes the VLAN and ADQ cloud filter lists.
- It can skip Flow Director rules still marked ACTIVE even if the
  PF has lost them.
- It can skip enabling promiscuous or all-multicast mode because
  it still thinks the PF has those modes enabled.

These gaps exist today. With v4, queues can restart automatically
even though tagged traffic may still be dropped or packets may
reach the wrong queue.

For v5, I propose restarting queues automatically only when the
primary MAC and unicast/multicast filters are all we need to restore.
I'd check before the driver clears the lists and again before
restart. I haven't implemented or tested those checks yet.

These checks would apply only to automatic restarts. Administrators
could still bring the interface down and back up, but that may
not restore lost filters.

Tony, Przemek, if the VF needs VLAN filters for nonzero VIDs,
ADQ cloud filters, Flow Director rules or promiscuous/all-multicast
mode restored, can v5 leave the queues stopped and log the reason?
If not, which of these settings must v5 restore?

[1] https://lore.kernel.org/intel-wired-lan/179699108213.26732.12249007405899648204.iavf-v4-review-reply@gmail.com/
[2] d90b85c23b3d ("net: add retry mechanism to ndo_set_rx_mode_async")
    https://git.kernel.org/netdev/net-next/c/d90b85c23b3d

Drafted with AI assistance (Codex).

Thanks,
Alexander
