Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08C7606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 23 Dec 2026 19:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=lH2QV0cT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiZaHH/I
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AD51880FB9;
	Wed, 23 Dec 2026 19:49:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NPx7_NuQJumi; Wed, 23 Dec 2026 19:49:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BDA5080FBA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798055342;
	b=dlLBU2zZhKRyYMs4qwzIKll8KOWBV4vW2HviQX67pu+0c3RyjHIDeEmX/rgM5weIO4YT
	 ewW0HU5SzfZ8R5JSh5NrLp5MZi7rrTmWTM8dfETyc3He9sx7MQQ1F5l3kRL8GTQIjwoIz
	 6smn1IwuqabbSYVVSpi9HNVhA5t2pQ/AnN9hPCO+TNPgxEA2H1y4B1BJgV/jjBUeAohH5
	 16r908O53X7QJdoYV0B4tLuElAaoFkdxJS0t2gVzRqSvvM49XERG0bPY6JxwmiaH+NWZ8
	 XaB/SRApli+31sPU+QY1g13qy38H89VBu23GPkfx+x42GE+ZUv69Q/v/oh6rPfeYyFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798055342;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/aMKPF2Yowgn/qqp3j381t5TKuYYiQbgLeGjBT5sB28=;
	b=HSIz4IZf962G7DJkrYYpf8NNXy7R7XSMamoRrootosI4hUIzeCx16BXfoJkRA9dmNZDZ
	 LL7sDc4DNZLNSwUhW1+K1KTSc5+quRSdmvkiaTa0/PD1tYzQfWlNEG7xVZTBWr2+Um2nh
	 9/mLq0ppPqiWGxWZWLYOKrXpA9dUQV2Gd6TvjQM9wE1orcXLQ5AeWT1gDlQYb95XrGj8u
	 8iajozkF6tXHZpVibCdpZQvPDrJrG3KWsUoZsNVolzqhNhYlJkWnWN/ylsAHnW1mcz525
	 QsLtCHtYK5oenbDu4j7PmH6KMQs4TlFCF8vwIP/j+c+wUvvpffdhiQxDFsRjO7V8TqA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HiZaHH/I";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798055342;
	bh=/aMKPF2Yowgn/qqp3j381t5TKuYYiQbgLeGjBT5sB28=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lH2QV0cTfHeY1UvriE16hfK2IEkBrb3BPSXdjhwWsedCzAFRmuQeErKEkOPhU4skh
	 m50Na50ZI6AOZgiswA/l7H3mfec8ayXKvq2lTKxjFdAwqhYal5G2twbAWv6wPF6Dub
	 d09xZw/jp+xTO7FSnKld96/9sr1pKYe+WU2MqNwY1HxdnPhQPiwGp7wLOv8wrn3oIZ
	 S9Ear8PtM0yE+nlvZxY0MDZnI39lyJrhZ3GPSezHLg8wWhscT/qlq5ktJBExJ5B9u7
	 +76NFl9UBag/q23xTJHMJBOsu68hErWJbdcHmFdjCQB8JxWELXoKWPcrAdsnS6/bEJ
	 rYGekp1UciPAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BDA5080FBA;
	Wed, 23 Dec 2026 19:49:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id F167322B
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 19:49:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D7A5F80FBA
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 19:49:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E4ccXP49XCa1 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 19:49:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B59C780FB9
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=HiZaHH/I
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B59C780FB9
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 19:49:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C6013412D6;
 Wed, 23 Dec 2026 19:48:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A229E1F000D9;
 Wed, 23 Dec 2026 19:48:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798055339;
 bh=/aMKPF2Yowgn/qqp3j381t5TKuYYiQbgLeGjBT5sB28=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=HiZaHH/IYnzC7uX7hTIJku0B/gYxt+bjm5McTOnxDS4XVPcNRaEHroarAkGDIP571
 R2VmRSOzfGndM1dqTU065ch83H1mLaCBmvZE0cVAaEdyAU5D1pnmJsnch/31adgZci
 8ElsCe7Q6b40O6Rz2m0WkhAemc0eJConjE6H/U3KVu/iHBqLKLCQDMAeq3vGeC9I1X
 e+kuvTepjE1wU7mpkgLlrh5baCi09qPz3HIRF2g/h6TWnSK+HF8pVYbc3RAIGCZRYG
 N7bGI2vmZNWpy5+slD/DQWC/v1+YGJ06QxmqBtVXYNe/9JyKKEM6fegbKgyk5cW08i
 4jBttzLbRRsGQ==
Subject: Re: [PATCH net v3] idpf: wait for the reset completed state in
 idpf_check_reset_complete()
From: netdev-bot+sashiko@kernel.org
To: brianvv@google.com
Cc: brianvv.kernel@gmail.com, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 madhu.chittim@intel.com, joshua.a.hay@intel.com, linux-kernel@vger.kernel.org, 
 decot@google.com, boolli@google.com, emil.s.tantilov@intel.com,
 pmenzel@molgen.mpg.de, aleksandr.loktionov@intel.com, Samuel.salin@intel.com
Date: Wed, 23 Dec 2026 19:48:58 +0000
Message-ID: <179805533821.179043.4677816135691200883@kernel.org>
In-Reply-To: <20261221194622.948378-1-brianvv@google.com>
References: <20261221194622.948378-1-brianvv@google.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch makes idpf_check_reset_complete()
  (drivers/net/ethernet/intel/idpf/idpf_lib.c:1901-1903) accept only…

--

idpf: wait for the reset completed state in idpf_check_reset_complete()

This patch changes idpf_check_reset_complete() so that it treats only
PFR_STATE/VFR_STATE == 01b (reset completed) as success. Before, any
non-zero value counted, including 10b (function active). The goal is to
stop the driver from re-creating the mailbox while an FLR of an active PF
is still in progress on the E2100.

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> index bf59d63bb7ec8..a07b2a771d58a 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> @@ -1898,7 +1898,8 @@ static int idpf_check_reset_complete(struct idpf_adapter *adapter,
>  		 * register for us yet and 0xFFFFFFFF is not a valid value for
>  		 * the register, so treat that as invalid.
>  		 */
> -		if (reg_val != 0xFFFFFFFF && (reg_val & reset_reg->rstat_m))
> +		if (reg_val != 0xFFFFFFFF &&
> +		    (reg_val & reset_reg->rstat_m) == IDPF_RSTAT_COMPLETE)
>  			return 0;

[Severity: High]
Could this cause a regression for VFs on the IDPF_HR_DRV_LOAD path?

On the PF, the DRV_LOAD trigger writes PFSWR, so a reset is actually
started. On the VF, idpf_vf_trigger_reset() sends nothing for DRV_LOAD:

drivers/net/ethernet/intel/idpf/idpf_vf_dev.c:idpf_vf_trigger_reset() {
	/* Do not send VIRTCHNL2_OP_RESET_VF message on driver unload */
	if (trig_cause == IDPF_HR_FUNC_RESET &&
	    !test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
		idpf_send_vf_reset_msg(adapter);
}

idpf_remove() sets IDPF_REMOVE_IN_PROG before its "leave the device clean"
call, so on a VF that call sends nothing either:

drivers/net/ethernet/intel/idpf/idpf_main.c:idpf_remove() {
	set_bit(IDPF_REMOVE_IN_PROG, adapter->flags);
	...
	/* Be a good citizen and leave the device clean on exit */
	adapter->dev_ops.reg_ops.trigger_reset(adapter, IDPF_HR_FUNC_RESET);
	...
}

The spec text quoted in the commit message says the control plane writes
10b once VERSION completes, and that 10b stays until a reset finishes. In
two cases a VF can then reach the DRV_LOAD poll with VFGEN_RSTAT at 10b
and no reset pending:

  - The VF driver is rebound or reloaded (unbind/bind, or rmmod/modprobe
    in a guest) after an earlier instance completed VERSION.

  - The init_failed retry in idpf_vc_core_init() runs after VERSION
    succeeded but GET_CAPS or a later step failed:

	adapter->state = __IDPF_VER_CHECK;
	libie_ctlq_xn_shutdown(adapter->xnm);
	set_bit(IDPF_HR_DRV_LOAD, adapter->flags);
	queue_delayed_work(adapter->vc_event_wq, &adapter->vc_event_task,

In both cases the call chain is:

vc_event_task -> idpf_init_hard_reset()
  -> reg_ops->trigger_reset(adapter, IDPF_HR_DRV_LOAD)   (no-op on VF)
  -> idpf_check_reset_complete()

With this change the poll would never see 01b. It would loop 2000 times
at 5-10 ms (10-20 seconds), print "Device reset timeout!" and return
-EBUSY. idpf_init_hard_reset() would then log:

	dev_err(dev, "The driver was unable to contact the device's firmware. Check that the FW is running. Driver state= 0x%x\n",
		adapter->state);
	goto unlock_mutex;

After that, IDPF_HR_DRV_LOAD stays set (it is tested with test_bit(), not
test_and_clear_bit()). Nothing requeues the task, and the netdev is never
reattached. Wouldn't that leave the VF unusable until the driver is
reloaded or the function is reset by something outside the driver? Before
this patch, 10b was accepted and the VF came up.

For comparison, iavf_check_reset_complete() accepts both
VIRTCHNL_VFR_VFACTIVE and VIRTCHNL_VFR_COMPLETED.

The commit message names VFGEN_RSTAT/VFR_STATE, but the analysis and
testing cover only the PF (8086:1452). It also says the new check:

  "does not depend on how the field got to its current value"

That holds only if a reset was always requested or detected beforehand,
which is not the case on the VF DRV_LOAD path. The kernel-doc for
idpf_check_reset_complete() ("-EBUSY if it's in reset") and the firmware
error message would also be inaccurate here.

Would it work to either send a VF reset on DRV_LOAD and on the retry
path, or to apply the strict 01b check only when a reset is actually in
flight?

>  
>  		usleep_range(5000, 10000);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221194622.948378-1-brianvv%40google.com
