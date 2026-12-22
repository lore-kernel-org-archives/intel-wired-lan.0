Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347C2606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 22:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9pFreg1y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a/4StcAF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0DB3460A46;
	Tue, 22 Dec 2026 22:08:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VTFXD5TrdVD7; Tue, 22 Dec 2026 22:08:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EEE3660901
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797977308;
	b=mDQZshqy3AdIOKByBeAv4qA7lh8nv1O5BCquOZ/YCRfX8olIffwuzgcC+paFoXlvOmDa
	 CwOkhAJk9u7y+cLxKfuzDQVaQkBIU75kQ98+qVcwYMmjPMr+2jBzHP7/f3mZ+RC6EQtzu
	 /+RXg711quR2At7KDRyuqIoCuawDwfdQssGXbdnt6hoGFm6tiJ6EWzetbTn3r/qgdDewS
	 XXC9nRJ1aynV2ljPRN6cxH/ZFbaPtCFFHS0REZ0OyK1f2wsPDFtdfDrpwAEaYD8xP9sZ2
	 Fxw2w51ZRJHgSdFyRYMQx7NXWEILVpO9ERirkfSZXQ6JRsuMkCVVZIQia1fJVEnQgWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797977308;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sN3ZU4gZNG7pXvlTL33sl50uHeDBkdvEQKPC8ieqysI=;
	b=TBIVsrRL0CDdC6qB+L5JcPCBYLBcbDm5E7VEhuB4s8Qf4/p8AIaLiZE/pvdE89g4/Vvh
	 CLCopmvTqwUFi8bfo8+PHEsdmw1npcJqTuLqArZdePcMCXUhMwvi08b1gvLnj36sKCMXD
	 p9DTG9mdlW9MogIzKw5wgDvSyIdh3MUurh86qaAKOMO1gVTi3ygikjmnhq7eT5UH5JFjd
	 D4dcLx/SSIjojiV2LDVt6o3eLDwaEs4swSH8/XHtdvbEk8LlX8wARBOXNUymuZyKatNOD
	 7LC/tqi32a8+Ib1ZX6g8IXktiaQLvnwk4gQCycvjBcsb1SItmT00iU6oa/FyJezB//A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797977308;
	bh=sN3ZU4gZNG7pXvlTL33sl50uHeDBkdvEQKPC8ieqysI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=9pFreg1yE6cu841PUqOVtVqk7txKbpf+Mc3x+s6K5QqSebO3IMpDwrRS3HEjC09D+
	 LAqQlOEJ5IRO1cMISmMhM59fP9vdG9zkeFtNVsi4V88A2OfrUl2rC0EBqPD8sKTtTO
	 eR/6Xm4g2g0NSXElOXuIQAPq1SK3bWiJUWHw+rVTZ4zmILfVnGZrSDrPcs3WX+Z9Zw
	 TsJhRqtqWcSuQJFd76xa14H9JZ/2LQtQ+L8201Y/tpFy/jgmFm3UDaVvbH+ElYTfSv
	 7dnFR1CUAw0l3hjYxth9hjzTJs+dAYzJm0+vvisuGGQIMGrxLCqL8PVXtu95sVKHuL
	 rJOYc9coX6aVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EEE3660901;
	Tue, 22 Dec 2026 22:08:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E92193F0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 22:08:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CF004401E0
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 22:08:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SupLUzeESgQE for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 22:08:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9E9EA4019A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1129"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1129; helo=mail-yw1-x1129.google.com;
 envelope-from=jameswidner2@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=a/4StcAF
Received: from mail-yw1-x1129.google.com (mail-yw1-x1129.google.com
 [IPv6:2607:f8b0:4864:20::1129])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9E9EA4019A
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 22:08:24 +0000 (UTC)
Received: by mail-yw1-x1129.google.com with SMTP id
 00721157ae682-8b90daf44d5so13362837b3.2
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 14:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797977303; x=1798582103; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sN3ZU4gZNG7pXvlTL33sl50uHeDBkdvEQKPC8ieqysI=;
 b=a/4StcAFSdLFCqQIorVCJql50CFSNcOZZedis+LvTAMLFEppwrmblN1x/hBxsn1elE
 4vk3EDgxOJABus+OJKTlbPEWY1sx6DowkEyMfkS1j0/vOPaUUi1fPgQuM1Ibpkr+c2hb
 nsnwARk7EY2a2EryR3AKkINJC46IQTEYia5f8NzgUKHidMwlL54xBaXLKe8cbTYAUxqG
 xn2bNkyKhiraBEZOIVIiQhynPEiRd2sXrZ688NMMcXfQCJkfhOq64r0w4ziKNqOUoAk4
 e85At0RQvVWBGqETJvlt6GkgyQ9WnC8KGXcAP6a/9q0mwVyFwpmHxROTCR/Erf91v1r7
 iG3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797977303; x=1798582103;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sN3ZU4gZNG7pXvlTL33sl50uHeDBkdvEQKPC8ieqysI=;
 b=onrpssjatgLLWWJqTi0a8RRozKkDD06KX/BEmA0KYO+BjCXEADwScRMAFCG9ByPTrQ
 7xDCFKRsrmzF67Z3tkpLpH6dfj6GwrMRa62q1M+pElm/QwreaYcBy+g2npIHHc2WQDbJ
 blhq0UZ6Bq+x07ADX9NZUp3T52QpLN2hwiG5uKsZPJuQaQLXbofMXLv7ppELwqcFOhaQ
 JqotSjxAWthlbSJJidYX9sHfSmU3vekx2Rz+jYBs1EfrqSZUgkcGVo9mNBDRyOg3LKgo
 mXOWOnnNMeDdrjJBp5DcoUEa4LV8HpqI9Xxbz2RMZi4yUz53CIog3WFlbZrk4a0/qOw6
 deCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHTVov750dTrdE024V8ua03LsyAXqJY1igtMszlEKRU5VhQbuP0fRMPmJEIPjwMDvNfmCUDpGMydxR7hV19og0=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGifLlRYkV9qmwqFh0jhVv4yqwT0MxbXNjb5Ts0ZO+7b3sfuTso
 7AFTE7zPD2friG51P0YUk5SMVjd5Nkroozcj4oM7SPQRg8Out1dKVsgo
X-Gm-Gg: AZFdTZc5Pdg0bmdP1PBWnnProVAmAqMAaKFV/EyJOe/O3hBFKJ4nmce8cikumInvaXX
 qeZG/YKTIkXlSUAPYxV7FUaDqzzUQeuALor0QFZ7U62NioBdCkfOGPJ+6XRLzyki7TtkyDWiwen
 +j2+8PIWsBXUaMmWyESyPfr2rLWRnCFVHEXgrRmL/ZQNJBOFQn5U+anZKhqZ2CQBxCNm2qPwond
 gYY1tZi23bYgp5mXf3vAOrm47PMiH2tVZw41a1m6Opn0eExgTwr9OxvyiCFI1lT+rTNxna1fK3L
 0fPs+8K0HTNnKKOTNjoezFe8U+jhyngIuEevA25s9NGn5cs+NdjAluXBIZ3kwlxSPolV2HVGE2U
 aCJYga9KVE5PhQFA2o44uZj/CJyr/0xdj3ABQpbVmi6o3+Dajfj+wAmH9oKp+C7hJgTFSoJiw2N
 iOZI1pDlMLQGBHynhf7KtyjEAJzcYvyv8IM3OmNXzeAv/t3CFQQRDLDbpvx49j5OynaBr26e54m
 L3qfgAJRG/Hi3X8Bl6NrUMWynlhFe8NrmEZMfZ1sL7m3RqxlGqDSTPoGppunZ+QL/or0A8eqV6b
 hLCFVbrkZD98vFpUiAWpjGwgrDv4QQP+AZ2VNFUzQoBL0k5c7cVdMH08jotBTRfC2rPva5aqjTP
 J2N0CTw==
X-Received: by 2002:a05:690c:dc9:b0:8b8:e5f8:82a0 with SMTP id
 00721157ae682-8b9192d1343mr13691917b3.53.1797977302958; 
 Tue, 22 Dec 2026 14:08:22 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b8eca28c3fsm47010007b3.39.2026.12.22.14.08.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 14:08:22 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Jedrzej Jagielski <jedrzej.jagielski@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Jesse Brandeburg <jbrandeb@kernel.org>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Subject: [PATCH iwl-net v3 2/2] i40e: return the error when a DCB change fails
 after port Tx suspend
Date: Tue, 22 Dec 2026 22:08:20 +0000
Message-ID: <20261222220820.1792330-3-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222220820.1792330-1-jameswidner2@gmail.com>
References: <20261222220820.1792330-1-jameswidner2@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i40e_hw_dcb_config() programs a new DCB configuration in several
steps. If "Modify Port ETS" or "DCB Updated" fails after the port was
suspended, the function jumps to the resume step, and the result of
the resume replaces the error. The dcbnl request that asked for the
change gets 0. I40E_FLAG_DCB_ENA already has the new value.

With I40E_HW_CAP_USE_SET_LLDP_MIB (X722, and X710/XL710 with firmware
4.40 or later) the function also goes on to i40e_hw_set_dcb_config(),
which stores the rejected configuration in hw->local_dcbx_config.

Return the error, unless the resume or the queue wait fails too; then
that later error is returned. Change I40E_FLAG_DCB_ENA only together
with hw->local_dcbx_config. Skip the Set LLDP MIB step after a
failure.

A failed "DCB Updated" comes after the Rx ETS, PFC and packet buffer
registers were written. Request a PF reset there, as after a failed
suspend or resume. The PF reset does not clear these registers. The
rebuild sets the driver's default configuration with one traffic
class, so the old configuration is lost in this case.

A rejected Set LLDP MIB command is still not reported. That error is
lost in i40e_hw_set_dcb_config(), which this patch does not change.

Arkadiusz Kubalewski pointed out the problem in his review of the
previous version of patch 1.

I tested this on an X710-T4L (NVM 9.53, firmware 9.153) passed
through to a KVM guest, with the link at 1 Gbps and firmware LLDP
disabled. This card has I40E_HW_CAP_USE_SET_LLDP_MIB. The firmware
rejects this request at "Modify Port ETS" with EINVAL:

  dcb ets set dev eth0 tc-tsa 0:ets 1:ets tc-bw 0:0 1:100 \
      prio-tc 0:0 1:0 2:0 3:0 4:1 5:1 6:1 7:1

I booted an unpatched kernel and a kernel with both patches once each,
and sent four such requests in each boot (three as above, one with the
shares swapped). The unpatched driver reported the rejected
configuration as the current one all four times. The patched driver
kept the old configuration and logged the failure all four times.
Changes between one and two traffic classes still worked afterwards.

"DCB Updated" did not fail in these runs. I tested that failure with
KUnit and a stubbed admin queue, up to the reset request. I did not
test the reset itself.

Claude Mythos 5.2 and Claude Opus 5.6 helped with research and tests.
I reviewed this patch and take responsibility for it.

Reported-by: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>
Closes: https://lore.kernel.org/all/MW4PR11MB698422F21178E41B23C95CEE9B58A@MW4PR11MB6984.namprd11.prod.outlook.com/
Fixes: 4b208eaa8078 ("i40e: Add init and default config of software based DCB")
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
New in v3.

KUnit with a stubbed admin queue: 8 of 8 cases pass with this series.
With patch 1 only, 5 of 7 pass. The two that fail are a rejected
"Modify Port ETS" and a rejected "DCB Updated": the function returns 0
and the flag has the new value. The eighth case sets
I40E_HW_CAP_USE_SET_LLDP_MIB and was run with both patches only.

The hardware run was made before the reset request was moved behind
the resume. That change touches only the path of a failed "DCB
Updated".

The hardware logs show exit status 0 for the refused requests, with
and without this patch. That is the dcb tool in the guest (iproute2
6.1.0), which ignores the error from the kernel for ETS requests
(fixed in iproute2 6.2.0 by d0e02f35af33, "dcb: Do not leave ACKs in
socket receive buffer"). The error now returned shows in the driver
line "Failed setting DCB ETS configuration err -EIO". Its aq_err is
OK because the resume command came after the failed one.

Not changed here: when the firmware rejects Set LLDP MIB,
i40e_hw_set_dcb_config() replaces that error with the result of the
resume, so the request still returns 0. I saw this on the same card
with the unmodified driver (all classes strict: EINVAL). The function
is also used by i40e_dcb_sw_default_config(), which has three callers,
so I left it for a separate patch.

 drivers/net/ethernet/intel/i40e/i40e_main.c | 34 +++++++++++++++++----
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index 937d95360..999700dfb 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -6959,6 +6959,7 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i40e_dcbx_config *new_cfg)
 	struct i40e_hw *hw = &pf->hw;
 	u8 num_ports = hw->num_ports;
 	bool need_reconfig;
+	bool reset = false;
 	int ret = -EINVAL;
 	u8 lltc_map = 0;
 	u8 tc_map = 0;
@@ -7022,12 +7023,6 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i40e_dcbx_config *new_cfg)
 			clear_bit(__I40E_PORT_SUSPENDED, pf->state);
 			goto err;
 		}
-
-		/* Enable DCB tagging only when more than one TC */
-		if (new_numtc > 1)
-			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
-		else
-			clear_bit(I40E_FLAG_DCB_ENA, pf->flags);
 	}
 
 	/* Configure Port ETS Tx Scheduler */
@@ -7079,17 +7074,28 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i40e_dcbx_config *new_cfg)
 		dev_info(&pf->pdev->dev,
 			 "DCB Updated failed, err %pe aq_err %s\n",
 			 ERR_PTR(ret), libie_aq_str(pf->hw.aq.asq_last_status));
+		reset = true;
 		goto out;
 	}
 
 	/* Update the port DCBx configuration */
 	*old_cfg = *new_cfg;
 
+	/* Enable DCB tagging only when more than one TC */
+	if (need_reconfig) {
+		if (new_numtc > 1)
+			set_bit(I40E_FLAG_DCB_ENA, pf->flags);
+		else
+			clear_bit(I40E_FLAG_DCB_ENA, pf->flags);
+	}
+
 	/* Changes in configuration update VEB/VSI */
 	i40e_dcb_reconfigure(pf);
 out:
 	/* Re-start the VSIs if disabled */
 	if (need_reconfig) {
+		int cfg_ret = ret;
+
 		ret = i40e_resume_port_tx(pf);
 
 		clear_bit(__I40E_PORT_SUSPENDED, pf->state);
@@ -7097,6 +7103,12 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i40e_dcbx_config *new_cfg)
 		if (ret)
 			goto err;
 
+		/* The PF reset restarts the VSIs */
+		if (reset) {
+			ret = cfg_ret;
+			goto err;
+		}
+
 		/* Wait for the PF's queues to be disabled */
 		ret = i40e_pf_wait_queues_disabled(pf);
 		if (ret) {
@@ -7109,12 +7121,22 @@ int i40e_hw_dcb_config(struct i40e_pf *pf, struct i40e_dcbx_config *new_cfg)
 			set_bit(__I40E_CLIENT_SERVICE_REQUESTED, pf->state);
 			set_bit(__I40E_CLIENT_L2_CHANGE, pf->state);
 		}
+		/* The new configuration was not programmed: report it */
+		if (cfg_ret) {
+			ret = cfg_ret;
+			goto err;
+		}
 		/* registers are set, lets apply */
 		if (test_bit(I40E_HW_CAP_USE_SET_LLDP_MIB, pf->hw.caps))
 			ret = i40e_hw_set_dcb_config(pf, new_cfg);
 	}
 
 err:
+	/* Part of the new configuration is in use: go back to the default */
+	if (reset) {
+		set_bit(__I40E_PF_RESET_REQUESTED, pf->state);
+		i40e_service_event_schedule(pf);
+	}
 	return ret;
 }
 
-- 
2.43.0

